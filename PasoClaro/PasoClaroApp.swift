//
//  PasoClaroApp.swift
//  PasoClaro
//
//  FULL REWRITE — COPY/PASTE READY (Single-file MVP)
//  ✅ EN/ES toggle (AppStorage)
//  ✅ Employer flow + Worker flow + Packet preview
//  ✅ Real uploads: Images + PDFs (Photos/Files) via fileImporter
//  ✅ Local persistence: progress + metadata saved in UserDefaults
//  ✅ Stores files in app Documents directory
//  ✅ Document list: delete/replace + preview (Image + PDF)
//  ✅ No "visa promises": disclaimers everywhere
//

import SwiftUI
import UIKit
import UniformTypeIdentifiers
import PDFKit

// MARK: - App Entry

@main
struct PasoClaroApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

// MARK: - Language

enum PCLang: String, CaseIterable, Identifiable {
    case en, es
    var id: String { rawValue }
}

struct PCStrings {
    let lang: PCLang

    // App
    var appName: String { "PasoClaro" }
    var tagline: String { lang == .es ? "Te guiamos paso a paso, sin adivinar." : "Step-by-step, no guessing." }

    // Common
    var continueBtn: String { lang == .es ? "Continuar" : "Continue" }
    var backBtn: String { lang == .es ? "Volver" : "Back" }
    var homeBtn: String { lang == .es ? "Inicio" : "Home" }
    var resetBtn: String { lang == .es ? "Reiniciar" : "Reset" }
    var important: String { lang == .es ? "Importante" : "Important" }

    var disclaimerShort: String {
        lang == .es
        ? "PasoClaro ayuda a preparar documentos y guiar el proceso. NO emite visas ni garantiza aprobación. La decisión la toma únicamente el gobierno."
        : "PasoClaro helps prepare documents and guide the process. It does NOT issue visas or guarantee approval. The government decides."
    }

    // Home
    var employerStart: String { lang == .es ? "Soy el empleador (Usuario A)" : "I am the employer (User A)" }
    var workerStart: String { lang == .es ? "Soy la trabajadora (Usuario B)" : "I am the worker (User B)" }
    var easyDesignTitle: String { lang == .es ? "Diseñado para ser fácil" : "Designed to be easy" }
    var easyDesignBody: String {
        lang == .es
        ? "Solo preguntas de Sí/No, un solo precio, un solo plan. Si falta algo, se convierte en el siguiente paso (sin errores)."
        : "Only Yes/No questions, one price, one plan. If something is missing, it becomes the next step (no errors)."
    }

    // Employer
    var employerIntroTitle: String { lang == .es ? "Empecemos (Usuario A)" : "Let’s start (User A)" }
    var planLockedTitle: String { lang == .es ? "Plan único (bloqueado)" : "Single plan (locked)" }
    func planLockedBody(hours: Int, months: Int, price: Int) -> String {
        lang == .es
        ? "\(hours) horas/semana · \(months) meses · Costo estimado: $\(price)/mes"
        : "\(hours) hours/week · \(months) months · Estimated: $\(price)/month"
    }
    var transparencyTitle: String { lang == .es ? "Transparencia" : "Transparency" }
    var transparencyBody: String {
        lang == .es
        ? "Este costo es una estimación mensual que incluye: pago del trabajo, costos requeridos del empleador, y una tarifa plana de la plataforma. Las tarifas del gobierno se pagan aparte directamente al gobierno."
        : "This monthly estimate includes worker pay, required employer costs, and a flat platform fee. Government fees are paid separately directly to the government."
    }

    var qCitizen: String { lang == .es ? "¿Eres ciudadano(a) de EE. UU. o residente permanente (Green Card)?" : "Are you a U.S. citizen or lawful permanent resident (Green Card)?" }
    var qCitizenSub: String { lang == .es ? "Esto es necesario para continuar." : "This is required to continue." }

    var qPersonal: String { lang == .es ? "¿La ayuda es para ti personalmente (no para negocio)?" : "Is the help for you personally (not for a business)?" }
    var qPersonalSub: String { lang == .es ? "Este flujo es solo para asistencia personal/doméstica." : "This flow is only for personal/domestic assistance." }

    var qBenefits: String { lang == .es ? "¿Recibes SSDI o beneficios de VA?" : "Do you receive SSDI or VA benefits?" }
    var qBenefitsSub: String { lang == .es ? "Solo ajusta el lenguaje del paquete para que sea claro y seguro." : "This only adjusts packet wording to be clear and safe." }

    var qWorkedBefore: String { lang == .es ? "¿Esta persona ya ha trabajado contigo antes?" : "Has this person worked for you before?" }
    var qWorkedBeforeSub: String { lang == .es ? "Esto suele ser importante para el contexto del empleo doméstico." : "This is often important context for domestic employment." }

    var notEligibleTitle: String { lang == .es ? "No disponible para este caso" : "Not available for this case" }
    var notEligibleWhyTitle: String { lang == .es ? "¿Por qué?" : "Why?" }
    var notEligibleWhyBody: String {
        lang == .es
        ? "Este MVP solo cubre asistencia personal/doméstica bajo criterios básicos. Si tus respuestas fueron “No”, esta ruta no es adecuada."
        : "This MVP only covers personal/domestic assistance under basic criteria. If you answered “No”, this route isn’t a fit."
    }
    var notEligibleNextTitle: String { lang == .es ? "Siguiente paso" : "Next step" }
    var notEligibleNextBody: String {
        lang == .es
        ? "En la versión completa, podremos agregar otras rutas y orientación, pero sin promesas ni atajos."
        : "In the full version, we can add other routes and guidance—without promises or shortcuts."
    }

    var employerReadyTitle: String { lang == .es ? "Listo, Usuario A" : "All set, User A" }
    func yourPlanBody(hours: Int, months: Int, price: Int) -> String {
        lang == .es
        ? "\(hours) horas/semana · \(months) meses · $\(price)/mes (estimado)"
        : "\(hours) hours/week · \(months) months · $\(price)/month (estimate)"
    }
    var reminderTitle: String { lang == .es ? "Recordatorio" : "Reminder" }
    var reminderBody: String { lang == .es ? "La app prepara documentos y guía. No otorga visas ni garantiza resultados." : "The app prepares documents and guidance. It does not issue visas or guarantee outcomes." }

    var answersTitle: String { lang == .es ? "Tus respuestas" : "Your answers" }
    var ansCitizen: String { lang == .es ? "Ciudadano/LPR" : "Citizen/LPR" }
    var ansPersonal: String { lang == .es ? "Personal (no negocio)" : "Personal (not business)" }
    var ansBenefits: String { lang == .es ? "SSDI/VA" : "SSDI/VA" }
    var ansWorked: String { lang == .es ? "Trabajó antes contigo" : "Worked for you before" }

    var generatePacket: String { lang == .es ? "Generar paquete" : "Generate packet" }
    var inviteWorker: String { lang == .es ? "Invitar a la trabajadora" : "Invite worker" }

    var inviteTitle: String { lang == .es ? "Invitar a Usuario B" : "Invite User B" }
    var inviteLinkTitle: String { lang == .es ? "Enlace de invitación" : "Invite link" }
    var copyLink: String { lang == .es ? "Copiar enlace" : "Copy link" }
    var tryWorkerHere: String { lang == .es ? "Probar flujo de trabajadora aquí" : "Try worker flow on this device" }

    // Worker
    var workerWelcomeTitle: String { lang == .es ? "Bienvenida (Usuario B)" : "Welcome (User B)" }
    var workerSimpleTitle: String { lang == .es ? "Simple y claro" : "Simple and clear" }
    var workerSimpleBody: String { lang == .es ? "Esta app ayuda a preparar documentos y explicarte pasos. No decide visas." : "This app helps prepare documents and explain steps. It does not decide visas." }

    var uploadIdTitle: String { lang == .es ? "Sube tu identificación" : "Upload your ID" }
    var noPassportNeededTitle: String { lang == .es ? "No necesitas pasaporte para empezar" : "No passport needed to start" }
    var noPassportNeededBody: String {
        lang == .es
        ? "Sube cualquier documento que tengas: cédula, ID, acta de nacimiento, pasaporte viejo (aunque esté vencido)."
        : "Upload any document you have: national ID, birth certificate, old passport (even expired)."
    }

    var yourCountry: String { lang == .es ? "Tu país" : "Your country" }
    var workedBeforeToggle: String { lang == .es ? "Ya trabajé con el empleador antes" : "I have worked for the employer before" }

    var uploadDoc: String { lang == .es ? "Subir documento" : "Upload document" }
    var docUploaded: String { lang == .es ? "Documento subido ✅" : "Document uploaded ✅" }

    var passportStatusTitle: String { lang == .es ? "Estado del pasaporte" : "Passport status" }
    func passportLabel(_ v: Bool?) -> String {
        switch v {
        case .none: return lang == .es ? "Pasaporte: (no indicado)" : "Passport: (not indicated)"
        case .some(false): return lang == .es ? "Pasaporte: NO tengo uno válido" : "Passport: I do NOT have a valid one"
        case .some(true): return lang == .es ? "Pasaporte: Sí tengo uno válido ✅" : "Passport: I have a valid one ✅"
        }
    }

    // Next step / waiting
    var nextStepTitle: String { lang == .es ? "Siguiente paso" : "Next step" }
    func needPassportBody(country: String) -> String {
        lang == .es
        ? "Para continuar con cualquier cita en embajada, primero debes tener pasaporte de \(country). No es un error: es solo el próximo paso."
        : "To continue with any embassy appointment, you need a passport from \(country). This isn’t an error—just the next step."
    }
    var whatToDoNowTitle: String { lang == .es ? "Qué hacer ahora" : "What to do now" }
    var whatToDoNowBody: String {
        lang == .es
        ? "Solicita el pasaporte en tu país (o en el consulado si estás fuera). Cuando lo tengas, lo subes aquí y el proceso continúa sin repetir nada."
        : "Apply for a passport in your country (or at a consulate if abroad). Once you have it, upload it here and the process continues without repeating anything."
    }
    var iHaveItUpload: String { lang == .es ? "Ya lo tengo: subir pasaporte" : "I have it: upload passport" }
    var workingOnIt: String { lang == .es ? "Aún no: estoy trabajando en esto" : "Not yet: I’m working on it" }

    var waitingTitle: String { lang == .es ? "Esperando pasaporte" : "Waiting for passport" }
    var savedTitle: String { lang == .es ? "Todo está guardado" : "Everything is saved" }
    var savedBody: String { lang == .es ? "Cuando tengas el pasaporte, lo subes y continuamos exactamente donde lo dejaste." : "When you have your passport, upload it and we’ll continue right where you left off." }

    // Job summary
    var jobSummaryTitle: String { lang == .es ? "Resumen del trabajo" : "Job summary" }
    var lockedConditionsTitle: String { lang == .es ? "Condiciones (bloqueadas)" : "Conditions (locked)" }
    func lockedConditionsBody(hours: Int, months: Int, price: Int) -> String {
        lang == .es
        ? "\(hours) horas/semana · \(months) meses · Estimado: $\(price)/mes"
        : "\(hours) hours/week · \(months) months · Estimate: $\(price)/month"
    }
    var rightsTitle: String { lang == .es ? "Tus derechos" : "Your rights" }
    var rightsBody: String {
        lang == .es
        ? "Tú conservas tu pasaporte. Puedes dejar el trabajo cuando quieras. No hay promesas. La embajada decide."
        : "You keep your passport. You can leave the job anytime. No promises. The embassy decides."
    }
    var acceptToggle: String { lang == .es ? "Entiendo y acepto estas condiciones" : "I understand and accept these conditions" }
    var acceptContinue: String { lang == .es ? "Aceptar y continuar" : "Accept and continue" }

    // Packet
    var packetReadyTitle: String { lang == .es ? "Paquete listo" : "Packet ready" }
    var includesTitle: String { lang == .es ? "Qué incluye" : "What it includes" }
    var includesBody: String {
        lang == .es
        ? "Contrato de empleo (borrador), lista de verificación y resumen de derechos. Esto es preparación, no garantía."
        : "Draft work agreement, checklist, and rights summary. This is preparation—not a guarantee."
    }
    var viewPacket: String { lang == .es ? "Ver paquete" : "View packet" }

    var previewTitle: String { lang == .es ? "Vista previa del paquete" : "Packet preview" }
    var previewDisclaimerTitle: String { lang == .es ? "Aviso" : "Notice" }
    var previewDisclaimerBody: String {
        lang == .es
        ? "PasoClaro ayuda a preparar documentación y guiar el proceso. No emite visas ni garantiza resultados. Decisión: gobierno."
        : "PasoClaro helps prepare documentation and guide the process. It does not issue visas or guarantee outcomes. Decision: government."
    }

    var sectionPlan: String { lang == .es ? "1) Resumen del plan" : "1) Plan summary" }
    func bulletPlan(price: Int) -> String {
        lang == .es
        ? "Costo estimado: $\(price)/mes (incluye tarifa plana de la plataforma)"
        : "Estimated cost: $\(price)/month (includes flat platform fee)"
    }
    func bulletHours(hours: Int) -> String { lang == .es ? "Horas: \(hours) por semana (bloqueado)" : "Hours: \(hours) per week (locked)" }
    func bulletMonths(months: Int) -> String { lang == .es ? "Duración: \(months) meses (bloqueado)" : "Duration: \(months) months (locked)" }

    var sectionChecklist: String { lang == .es ? "2) Checklist (Usuario B)" : "2) Checklist (User B)" }
    var sectionDraft: String { lang == .es ? "3) Contrato (borrador)" : "3) Agreement (draft)" }
    var sectionRights: String { lang == .es ? "4) Derechos clave" : "4) Key rights" }

    var checklist1: String { lang == .es ? "Pasaporte válido" : "Valid passport" }
    var checklist2: String { lang == .es ? "Contrato impreso / PDF" : "Printed contract / PDF" }
    var checklist3: String { lang == .es ? "Prueba de regreso (lazos a su país)" : "Proof of return (ties to home country)" }
    var checklist4: String { lang == .es ? "Documentos de identidad adicionales" : "Additional identity documents" }

    // Documents
    var documentsTitle: String { lang == .es ? "Documentos" : "Documents" }
    var addDocument: String { lang == .es ? "Agregar documento" : "Add document" }
    var delete: String { lang == .es ? "Eliminar" : "Delete" }
    var replace: String { lang == .es ? "Reemplazar" : "Replace" }
    var preview: String { lang == .es ? "Vista previa" : "Preview" }

    // Toast
    var toastLinkCopied: String { lang == .es ? "Enlace copiado" : "Link copied" }
    var toastReset: String { lang == .es ? "Reiniciado" : "Reset" }
    var toastPacketGenerated: String { lang == .es ? "Paquete generado" : "Packet generated" }
    var toastPassportUploaded: String { lang == .es ? "Pasaporte subido" : "Passport uploaded" }
    var toastWaiting: String { lang == .es ? "Estado: esperando pasaporte" : "Status: waiting for passport" }
    var toastSaved: String { lang == .es ? "Guardado ✅" : "Saved ✅" }

    // Yes/No
    var yes: String { lang == .es ? "Sí" : "Yes" }
    var no: String { lang == .es ? "No" : "No" }

    // Extra
    var yourPlanTitle: String { lang == .es ? "Tu plan" : "Your plan" }
}

// MARK: - App Modes

enum AppMode: String, Codable {
    case home

    // Employer
    case employerIntro
    case employerQ1Citizen
    case employerQ2PersonalOnly
    case employerQ3Benefits
    case employerQ4WorkedBefore
    case employerSummary
    case employerInviteWorker
    case employerNotEligible

    // Worker
    case workerIntro
    case workerUploadID
    case workerNeedPassportNextStep
    case workerWaiting
    case workerJobSummary
    case workerPacketReady

    // Preview
    case packetPreview
    case docPreview
}

// MARK: - Models

struct EmployerAnswers: Codable {
    var isUSCitizenOrLPR: Bool? = nil
    var personalNotBusiness: Bool? = nil
    var receivesSSDIorVA: Bool? = nil
    var workerWorkedBefore: Bool? = nil
}

enum WorkerStatus: String, Codable {
    case active
    case waitingForPassport
}

enum PCDocKind: String, Codable {
    case id
    case passport
    case other
}

struct PCDocument: Identifiable, Codable, Equatable {
    var id: String = UUID().uuidString
    var kind: PCDocKind
    var displayName: String
    var fileName: String          // stored in Documents folder
    var createdAt: TimeInterval = Date().timeIntervalSince1970
    var mimeHint: String? = nil   // "image" or "pdf"

    var fileURL: URL {
        PCFileStore.documentsDirectory.appendingPathComponent(fileName)
    }

    var isPDF: Bool {
        (fileURL.pathExtension.lowercased() == "pdf") || (mimeHint == "pdf")
    }

    var isImage: Bool { !isPDF }
}

struct WorkerProfile: Codable {
    var fullName: String = ""
    var country: String = "República Dominicana"
    var workedForEmployerBefore: Bool = true
    var understandsRights: Bool = false
    var status: WorkerStatus = .active

    // Passport is "state" not "ask first"
    var hasValidPassport: Bool? = nil

    // Documents
    var documents: [PCDocument] = []

    var hasAnyIDDoc: Bool {
        documents.contains(where: { $0.kind == .id })
    }

    var hasPassportDoc: Bool {
        documents.contains(where: { $0.kind == .passport })
    }
}

// MARK: - Persistence

struct PCAppState: Codable {
    var mode: AppMode = .home
    var employer: EmployerAnswers = EmployerAnswers()
    var worker: WorkerProfile = WorkerProfile()
    var inviteToken: String? = nil
}

enum PCPersist {
    static let stateKey = "pc_state_v1"
    static func load() -> PCAppState? {
        guard let data = UserDefaults.standard.data(forKey: stateKey) else { return nil }
        return try? JSONDecoder().decode(PCAppState.self, from: data)
    }
    static func save(_ state: PCAppState) {
        guard let data = try? JSONEncoder().encode(state) else { return }
        UserDefaults.standard.set(data, forKey: stateKey)
    }
    static func reset() {
        UserDefaults.standard.removeObject(forKey: stateKey)
    }
}

// MARK: - File Store

enum PCFileStore {
    static var documentsDirectory: URL {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
    }

    static func safeExtension(for url: URL, fallback: String) -> String {
        let ext = url.pathExtension.trimmingCharacters(in: .whitespacesAndNewlines)
        return ext.isEmpty ? fallback : ext
    }

    static func writeImportedFile(from sourceURL: URL, suggestedName: String) throws -> String {
        // Copy to Documents folder with unique filename
        let ext = safeExtension(for: sourceURL, fallback: "dat")
        let base = suggestedName
            .replacingOccurrences(of: " ", with: "_")
            .replacingOccurrences(of: "/", with: "_")
        let fileName = "\(base)_\(UUID().uuidString.prefix(6)).\(ext)"
        let dest = documentsDirectory.appendingPathComponent(fileName)

        // Security-scoped access for Files app
        let didStart = sourceURL.startAccessingSecurityScopedResource()
        defer { if didStart { sourceURL.stopAccessingSecurityScopedResource() } }

        if FileManager.default.fileExists(atPath: dest.path) {
            try FileManager.default.removeItem(at: dest)
        }
        try FileManager.default.copyItem(at: sourceURL, to: dest)
        return fileName
    }

    static func deleteStoredFile(named fileName: String) {
        let url = documentsDirectory.appendingPathComponent(fileName)
        try? FileManager.default.removeItem(at: url)
    }
}

// MARK: - Root

struct ContentView: View {

    // Fixed Program Defaults (Locked path)
    private let monthlyAllInPriceUSD: Int = 1900
    private let fixedHoursPerWeek: Int = 20
    private let fixedStayMonths: Int = 3

    // Language (persist)
    @AppStorage("pc_lang") private var langRaw: String = {
        let code = Locale.current.language.languageCode?.identifier ?? "es"
        return (code == "en") ? "en" : "es"
    }()

    private var lang: PCLang { PCLang(rawValue: langRaw) ?? .es }
    private var S: PCStrings { PCStrings(lang: lang) }

    // App State (persisted)
    @State private var mode: AppMode = .home
    @State private var employer = EmployerAnswers()
    @State private var worker = WorkerProfile()
    @State private var inviteToken: String? = nil

    // UI
    @State private var toast: Toast? = nil

    // Document preview state
    @State private var selectedDoc: PCDocument? = nil

    // File import
    @State private var importTargetKind: PCDocKind = .id
    @State private var replacingDocID: String? = nil
    @State private var showImporter: Bool = false

    var body: some View {
        NavigationStack {
            ZStack {
                switch mode {

                // Home
                case .home:
                    HomeView(S: S,
                             onStartEmployer: { mode = .employerIntro; persist() },
                             onStartWorker: { mode = .workerIntro; persist() })

                // Employer
                case .employerIntro:
                    EmployerIntroView(S: S,
                                      monthlyAllIn: monthlyAllInPriceUSD,
                                      hoursPerWeek: fixedHoursPerWeek,
                                      months: fixedStayMonths,
                                      onContinue: { mode = .employerQ1Citizen; persist() })

                case .employerQ1Citizen:
                    YesNoQuestionView(S: S,
                                      title: S.qCitizen,
                                      subtitle: S.qCitizenSub,
                                      onYes: { employer.isUSCitizenOrLPR = true; mode = .employerQ2PersonalOnly; persist() },
                                      onNo: { employer.isUSCitizenOrLPR = false; mode = .employerNotEligible; persist() })

                case .employerQ2PersonalOnly:
                    YesNoQuestionView(S: S,
                                      title: S.qPersonal,
                                      subtitle: S.qPersonalSub,
                                      onYes: { employer.personalNotBusiness = true; mode = .employerQ3Benefits; persist() },
                                      onNo: { employer.personalNotBusiness = false; mode = .employerNotEligible; persist() })

                case .employerQ3Benefits:
                    YesNoQuestionView(S: S,
                                      title: S.qBenefits,
                                      subtitle: S.qBenefitsSub,
                                      onYes: { employer.receivesSSDIorVA = true; mode = .employerQ4WorkedBefore; persist() },
                                      onNo: { employer.receivesSSDIorVA = false; mode = .employerQ4WorkedBefore; persist() })

                case .employerQ4WorkedBefore:
                    YesNoQuestionView(S: S,
                                      title: S.qWorkedBefore,
                                      subtitle: S.qWorkedBeforeSub,
                                      onYes: { employer.workerWorkedBefore = true; mode = .employerSummary; persist() },
                                      onNo: { employer.workerWorkedBefore = false; mode = .employerSummary; persist() })

                case .employerNotEligible:
                    NotEligibleView(S: S, onBackHome: resetAll)

                case .employerSummary:
                    EmployerSummaryView(S: S,
                                        monthlyAllIn: monthlyAllInPriceUSD,
                                        hoursPerWeek: fixedHoursPerWeek,
                                        months: fixedStayMonths,
                                        employer: employer,
                                        onGenerate: generateEmployerPacket,
                                        onInviteWorker: { mode = .employerInviteWorker; persist() },
                                        onBack: { mode = .home; persist() })

                case .employerInviteWorker:
                    EmployerInviteView(S: S,
                                       token: inviteToken ?? "—",
                                       onCopy: {
                                           copyToClipboard(inviteToken ?? "")
                                           showToast(S.toastLinkCopied)
                                       },
                                       onStartWorkerOnThisDevice: { mode = .workerIntro; persist() },
                                       onBack: { mode = .employerSummary; persist() })

                // Worker flow
                case .workerIntro:
                    WorkerIntroView(S: S,
                                    onContinue: { mode = .workerUploadID; persist() },
                                    onBack: { mode = .home; persist() })

                case .workerUploadID:
                    WorkerUploadIDView(
                        S: S,
                        worker: $worker,
                        onAddID: { beginImport(kind: .id, replacing: nil) },
                        onAddPassport: { beginImport(kind: .passport, replacing: nil) },
                        onDocTap: { doc in
                            selectedDoc = doc
                            mode = .docPreview
                            persist()
                        },
                        onDocDelete: { doc in
                            deleteDoc(doc)
                        },
                        onDocReplace: { doc in
                            beginImport(kind: doc.kind, replacing: doc.id)
                        },
                        onContinue: {
                            // rule: worker can start without passport, but can't proceed to embassy step without it
                            if worker.hasValidPassport == true || worker.hasPassportDoc {
                                mode = .workerJobSummary
                            } else {
                                mode = .workerNeedPassportNextStep
                            }
                            persist()
                        },
                        onBack: { mode = .home; persist() }
                    )

                case .workerNeedPassportNextStep:
                    WorkerPassportNextStepView(
                        S: S,
                        country: worker.country,
                        onUploadPassportNow: { beginImport(kind: .passport, replacing: nil) },
                        onImWorkingOnIt: {
                            worker.status = .waitingForPassport
                            showToast(S.toastWaiting)
                            mode = .workerWaiting
                            persist()
                        },
                        onBack: { mode = .workerUploadID; persist() }
                    )

                case .workerWaiting:
                    WorkerWaitingView(
                        S: S,
                        onUploadPassport: { beginImport(kind: .passport, replacing: nil) },
                        onBackHome: resetAll
                    )

                case .workerJobSummary:
                    WorkerJobSummaryView(S: S,
                                         monthlyAllIn: monthlyAllInPriceUSD,
                                         hoursPerWeek: fixedHoursPerWeek,
                                         months: fixedStayMonths,
                                         worker: $worker,
                                         onAccept: { mode = .workerPacketReady; persist() },
                                         onBack: { mode = .workerUploadID; persist() })

                case .workerPacketReady:
                    WorkerPacketReadyView(S: S,
                                          onPreview: { mode = .packetPreview; persist() },
                                          onBackHome: resetAll)

                case .packetPreview:
                    PacketPreviewView(S: S,
                                      employer: employer,
                                      worker: worker,
                                      monthlyAllIn: monthlyAllInPriceUSD,
                                      hoursPerWeek: fixedHoursPerWeek,
                                      months: fixedStayMonths,
                                      onBack: { mode = .workerPacketReady; persist() },
                                      onBackHome: resetAll)

                case .docPreview:
                    DocumentPreviewView(
                        S: S,
                        doc: selectedDoc,
                        onBack: { mode = .workerUploadID; persist() }
                    )
                }

                if let toast {
                    VStack {
                        Spacer()
                        ToastView(text: toast.text)
                            .padding(.bottom, 28)
                    }
                    .transition(.move(edge: .bottom).combined(with: .opacity))
                    .animation(.spring(response: 0.35, dampingFraction: 0.9), value: toast.id)
                }
            }
            .navigationTitle(S.appName)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItemGroup(placement: .topBarTrailing) {
                    Menu {
                        Button("English") { langRaw = "en" }
                        Button("Español") { langRaw = "es" }
                    } label: {
                        Image(systemName: "globe")
                    }
                    .accessibilityLabel("Language")

                    Button {
                        resetAll()
                        showToast(S.toastReset)
                    } label: {
                        Image(systemName: "arrow.counterclockwise")
                    }
                    .accessibilityLabel(S.resetBtn)
                }
            }
            .fileImporter(
                isPresented: $showImporter,
                allowedContentTypes: [.pdf, .image],
                allowsMultipleSelection: false
            ) { result in
                handleImportResult(result)
            }
            .onAppear {
                restoreIfAvailable()
            }
        }
    }

    // MARK: - Persistence

    private func persist() {
        let state = PCAppState(mode: mode, employer: employer, worker: worker, inviteToken: inviteToken)
        PCPersist.save(state)
    }

    private func restoreIfAvailable() {
        guard let s = PCPersist.load() else { return }
        mode = s.mode
        employer = s.employer
        worker = s.worker
        inviteToken = s.inviteToken
    }

    // MARK: - Reset

    private func resetAll() {
        // delete stored files too
        for d in worker.documents {
            PCFileStore.deleteStoredFile(named: d.fileName)
        }
        PCPersist.reset()
        mode = .home
        employer = EmployerAnswers()
        worker = WorkerProfile()
        inviteToken = nil
        selectedDoc = nil
    }

    // MARK: - Actions

    private func generateEmployerPacket() {
        inviteToken = "pasoclaro://invite/\(UUID().uuidString.prefix(8))"
        showToast(S.toastPacketGenerated)
        persist()
    }

    private func showToast(_ text: String) {
        let newToast = Toast(text: text)
        toast = newToast
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.6) {
            if toast?.id == newToast.id { toast = nil }
        }
    }

    private func copyToClipboard(_ text: String) {
        UIPasteboard.general.string = text
    }

    // MARK: - Documents

    private func beginImport(kind: PCDocKind, replacing: String?) {
        importTargetKind = kind
        replacingDocID = replacing
        showImporter = true
    }

    private func handleImportResult(_ result: Result<[URL], Error>) {
        switch result {
        case .failure:
            return
        case .success(let urls):
            guard let url = urls.first else { return }

            let isPDF = url.pathExtension.lowercased() == "pdf"
            let suggested = (importTargetKind == .passport) ? "passport" : (importTargetKind == .id ? "id" : "doc")
            do {
                // replace existing doc if needed
                if let replacing = replacingDocID,
                   let idx = worker.documents.firstIndex(where: { $0.id == replacing }) {
                    let old = worker.documents[idx]
                    PCFileStore.deleteStoredFile(named: old.fileName)
                    worker.documents.remove(at: idx)
                }

                let storedName = try PCFileStore.writeImportedFile(from: url, suggestedName: suggested)
                let displayName: String = {
                    switch importTargetKind {
                    case .passport: return isPDF ? "Passport (PDF)" : "Passport (Image)"
                    case .id: return isPDF ? "ID (PDF)" : "ID (Image)"
                    case .other: return isPDF ? "Document (PDF)" : "Document (Image)"
                    }
                }()

                let doc = PCDocument(
                    kind: importTargetKind,
                    displayName: displayName,
                    fileName: storedName,
                    createdAt: Date().timeIntervalSince1970,
                    mimeHint: isPDF ? "pdf" : "image"
                )

                worker.documents.insert(doc, at: 0)

                // update derived passport status
                if importTargetKind == .passport {
                    worker.hasValidPassport = true
                    worker.status = .active
                    if mode == .workerWaiting || mode == .workerNeedPassportNextStep {
                        mode = .workerJobSummary
                    }
                    showToast(S.toastPassportUploaded)
                } else {
                    showToast(S.toastSaved)
                }

                persist()

            } catch {
                // If copy fails, do nothing (safe)
            }
        }
    }

    private func deleteDoc(_ doc: PCDocument) {
        PCFileStore.deleteStoredFile(named: doc.fileName)
        worker.documents.removeAll(where: { $0.id == doc.id })

        // If we deleted passport doc and user didn't explicitly haveValidPassport true, reflect that
        if doc.kind == .passport {
            if !worker.hasPassportDoc {
                worker.hasValidPassport = false
                worker.status = .waitingForPassport
            }
        }

        // If previewing deleted doc, back out
        if selectedDoc?.id == doc.id {
            selectedDoc = nil
            mode = .workerUploadID
        }

        persist()
    }
}

// MARK: - Reusable UI

struct PCPrimaryButton: View {
    let title: String
    var systemImage: String? = nil
    var disabled: Bool = false
    let action: () -> Void

    var body: some View {
        Button {
            if !disabled { action() }
        } label: {
            HStack {
                Spacer()
                if let systemImage { Image(systemName: systemImage) }
                Text(title).font(.headline)
                Spacer()
            }
            .padding(.vertical, 14)
            .background(disabled ? Color.gray.opacity(0.25) : Color.accentColor.opacity(0.9))
            .foregroundStyle(disabled ? Color.secondary : Color.white)
            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
        }
        .buttonStyle(.plain)
        .disabled(disabled)
    }
}

struct PCSecondaryButton: View {
    let title: String
    var systemImage: String? = nil
    let action: () -> Void
    var body: some View {
        Button(action: action) {
            HStack {
                Spacer()
                if let systemImage { Image(systemName: systemImage) }
                Text(title).font(.headline)
                Spacer()
            }
            .padding(.vertical, 14)
            .background(Color.black.opacity(0.06))
            .foregroundStyle(.primary)
            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
        }
        .buttonStyle(.plain)
    }
}

struct InfoCard: View {
    let title: String
    let bodyText: String
    var icon: String = "info.circle"

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 20))
                .foregroundStyle(.tint)
                .padding(.top, 2)

            VStack(alignment: .leading, spacing: 6) {
                Text(title).font(.headline)
                Text(bodyText).font(.subheadline).foregroundStyle(.secondary)
            }
            Spacer(minLength: 0)
        }
        .padding(14)
        .background(.ultraThinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
    }
}

struct DividerLine: View {
    var body: some View {
        Rectangle().fill(Color.black.opacity(0.08)).frame(height: 1)
    }
}

struct AnswerRow: View {
    let label: String
    let value: String
    var body: some View {
        HStack {
            Text(label).foregroundStyle(.secondary)
            Spacer()
            Text(value).fontWeight(.semibold)
        }
    }
}

struct SectionCard<Content: View>: View {
    let title: String
    @ViewBuilder var content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(title).font(.headline)
            content
        }
        .padding(14)
        .background(.ultraThinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
    }
}

struct Bullet: View {
    let text: String
    init(_ text: String) { self.text = text }
    var body: some View {
        HStack(alignment: .top, spacing: 8) {
            Text("•").fontWeight(.bold)
            Text(text).font(.subheadline).foregroundStyle(.secondary)
            Spacer(minLength: 0)
        }
    }
}

// MARK: - Toast

struct Toast: Identifiable {
    let id = UUID()
    let text: String
}

struct ToastView: View {
    let text: String
    var body: some View {
        Text(text)
            .font(.subheadline.weight(.semibold))
            .padding(.horizontal, 14)
            .padding(.vertical, 10)
            .background(.ultraThinMaterial)
            .clipShape(Capsule())
            .overlay(Capsule().stroke(Color.black.opacity(0.08), lineWidth: 1))
    }
}

// MARK: - Screens

struct HomeView: View {
    let S: PCStrings
    let onStartEmployer: () -> Void
    let onStartWorker: () -> Void

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                VStack(alignment: .leading, spacing: 8) {
                    Text(S.appName)
                        .font(.system(size: 34, weight: .bold, design: .rounded))
                    Text(S.tagline)
                        .foregroundStyle(.secondary)
                }

                InfoCard(title: S.important, bodyText: S.disclaimerShort, icon: "exclamationmark.shield")

                PCPrimaryButton(title: S.employerStart, systemImage: "person.crop.circle.badge.checkmark") {
                    onStartEmployer()
                }

                PCSecondaryButton(title: S.workerStart, systemImage: "person.crop.circle") {
                    onStartWorker()
                }

                InfoCard(title: S.easyDesignTitle, bodyText: S.easyDesignBody, icon: "wand.and.stars")
            }
            .padding(18)
        }
    }
}

struct EmployerIntroView: View {
    let S: PCStrings
    let monthlyAllIn: Int
    let hoursPerWeek: Int
    let months: Int
    let onContinue: () -> Void

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text(S.employerIntroTitle)
                    .font(.system(size: 28, weight: .bold, design: .rounded))

                InfoCard(title: S.planLockedTitle, bodyText: S.planLockedBody(hours: hoursPerWeek, months: months, price: monthlyAllIn), icon: "lock")
                InfoCard(title: S.transparencyTitle, bodyText: S.transparencyBody, icon: "checkmark.seal")

                PCPrimaryButton(title: S.continueBtn, systemImage: "arrow.right") { onContinue() }
            }
            .padding(18)
        }
    }
}

struct YesNoQuestionView: View {
    let S: PCStrings
    let title: String
    let subtitle: String
    let onYes: () -> Void
    let onNo: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Spacer().frame(height: 4)

            Text(title)
                .font(.system(size: 24, weight: .bold, design: .rounded))

            Text(subtitle)
                .foregroundStyle(.secondary)

            Spacer().frame(height: 6)

            PCPrimaryButton(title: S.yes, systemImage: "checkmark.circle") { onYes() }
            PCSecondaryButton(title: S.no, systemImage: "xmark.circle") { onNo() }

            Spacer()
        }
        .padding(18)
    }
}

struct NotEligibleView: View {
    let S: PCStrings
    let onBackHome: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text(S.notEligibleTitle)
                .font(.system(size: 26, weight: .bold, design: .rounded))

            InfoCard(title: S.notEligibleWhyTitle, bodyText: S.notEligibleWhyBody, icon: "xmark.shield")
            InfoCard(title: S.notEligibleNextTitle, bodyText: S.notEligibleNextBody, icon: "arrow.forward.circle")

            PCPrimaryButton(title: S.homeBtn, systemImage: "house") { onBackHome() }

            Spacer()
        }
        .padding(18)
    }
}

struct EmployerSummaryView: View {
    let S: PCStrings
    let monthlyAllIn: Int
    let hoursPerWeek: Int
    let months: Int
    let employer: EmployerAnswers

    let onGenerate: () -> Void
    let onInviteWorker: () -> Void
    let onBack: () -> Void

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text(S.employerReadyTitle)
                    .font(.system(size: 28, weight: .bold, design: .rounded))

                InfoCard(title: S.yourPlanTitle, bodyText: S.yourPlanBody(hours: hoursPerWeek, months: months, price: monthlyAllIn), icon: "calendar")
                InfoCard(title: S.reminderTitle, bodyText: S.reminderBody, icon: "exclamationmark.triangle")

                VStack(alignment: .leading, spacing: 10) {
                    Text(S.answersTitle).font(.headline)
                    AnswerRow(label: S.ansCitizen, value: yesNo(employer.isUSCitizenOrLPR, S: S))
                    AnswerRow(label: S.ansPersonal, value: yesNo(employer.personalNotBusiness, S: S))
                    AnswerRow(label: S.ansBenefits, value: yesNo(employer.receivesSSDIorVA, S: S))
                    AnswerRow(label: S.ansWorked, value: yesNo(employer.workerWorkedBefore, S: S))
                }
                .padding(14)
                .background(Color.black.opacity(0.04))
                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))

                PCPrimaryButton(title: S.generatePacket, systemImage: "doc.badge.plus") { onGenerate() }
                PCPrimaryButton(title: S.inviteWorker, systemImage: "link") { onInviteWorker() }
                PCSecondaryButton(title: S.backBtn, systemImage: "chevron.left") { onBack() }
            }
            .padding(18)
        }
    }

    private func yesNo(_ v: Bool?, S: PCStrings) -> String {
        guard let v else { return "—" }
        return v ? S.yes : S.no
    }
}

struct EmployerInviteView: View {
    let S: PCStrings
    let token: String
    let onCopy: () -> Void
    let onStartWorkerOnThisDevice: () -> Void
    let onBack: () -> Void

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text(S.inviteTitle)
                    .font(.system(size: 28, weight: .bold, design: .rounded))

                InfoCard(title: S.inviteLinkTitle, bodyText: token, icon: "link")

                PCPrimaryButton(title: S.copyLink, systemImage: "doc.on.doc") { onCopy() }
                PCSecondaryButton(title: S.tryWorkerHere, systemImage: "iphone") { onStartWorkerOnThisDevice() }
                PCSecondaryButton(title: S.backBtn, systemImage: "chevron.left") { onBack() }
            }
            .padding(18)
        }
    }
}

struct WorkerIntroView: View {
    let S: PCStrings
    let onContinue: () -> Void
    let onBack: () -> Void

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text(S.workerWelcomeTitle)
                    .font(.system(size: 28, weight: .bold, design: .rounded))

                InfoCard(title: S.workerSimpleTitle, bodyText: S.workerSimpleBody, icon: "hand.raised")

                PCPrimaryButton(title: S.continueBtn, systemImage: "arrow.right") { onContinue() }
                PCSecondaryButton(title: S.backBtn, systemImage: "chevron.left") { onBack() }
            }
            .padding(18)
        }
    }
}

struct WorkerUploadIDView: View {
    let S: PCStrings
    @Binding var worker: WorkerProfile

    let onAddID: () -> Void
    let onAddPassport: () -> Void

    let onDocTap: (PCDocument) -> Void
    let onDocDelete: (PCDocument) -> Void
    let onDocReplace: (PCDocument) -> Void

    let onContinue: () -> Void
    let onBack: () -> Void

    private var passportSummary: String {
        if worker.hasPassportDoc { return S.passportLabel(true) }
        if let v = worker.hasValidPassport { return S.passportLabel(v) }
        return S.passportLabel(nil)
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text(S.uploadIdTitle)
                    .font(.system(size: 26, weight: .bold, design: .rounded))

                InfoCard(title: S.noPassportNeededTitle, bodyText: S.noPassportNeededBody, icon: "person.text.rectangle")

                VStack(alignment: .leading, spacing: 10) {
                    Text(S.yourCountry).font(.headline)

                    Picker(S.yourCountry, selection: $worker.country) {
                        Text("República Dominicana").tag("República Dominicana")
                        Text("Haití").tag("Haití")
                        Text("Colombia").tag("Colombia")
                        Text("México").tag("México")
                        Text("Venezuela").tag("Venezuela")
                        Text("Otro").tag("Otro")
                    }
                    .pickerStyle(.menu)

                    Toggle(S.workedBeforeToggle, isOn: $worker.workedForEmployerBefore)

                    DividerLine()

                    InfoCard(title: S.documentsTitle,
                             bodyText: worker.documents.isEmpty ? (S.lang == .es ? "Aún no has subido documentos." : "No documents uploaded yet.") : (S.lang == .es ? "Toca un documento para ver la vista previa." : "Tap a document to preview."),
                             icon: "folder")

                    VStack(spacing: 10) {
                        PCPrimaryButton(title: (S.lang == .es ? "Subir ID" : "Upload ID"), systemImage: "person.text.rectangle") {
                            onAddID()
                        }
                        PCPrimaryButton(title: (S.lang == .es ? "Subir pasaporte (si ya lo tienes)" : "Upload passport (if you have it)"),
                                        systemImage: "globe.americas.fill") {
                            onAddPassport()
                        }
                    }

                    Text(passportSummary)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .padding(.top, 4)

                    if !worker.documents.isEmpty {
                        VStack(alignment: .leading, spacing: 10) {
                            ForEach(worker.documents) { doc in
                                DocumentRow(S: S,
                                            doc: doc,
                                            onTap: { onDocTap(doc) },
                                            onDelete: { onDocDelete(doc) },
                                            onReplace: { onDocReplace(doc) })
                            }
                        }
                        .padding(.top, 6)
                    }
                }
                .padding(14)
                .background(Color.black.opacity(0.04))
                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))

                PCPrimaryButton(title: S.continueBtn,
                                systemImage: "arrow.right",
                                disabled: !worker.hasAnyIDDoc) {
                    onContinue()
                }

                PCSecondaryButton(title: S.backBtn, systemImage: "chevron.left") { onBack() }
            }
            .padding(18)
        }
    }
}

struct DocumentRow: View {
    let S: PCStrings
    let doc: PCDocument
    let onTap: () -> Void
    let onDelete: () -> Void
    let onReplace: () -> Void

    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: doc.isPDF ? "doc.richtext" : "photo")
                .foregroundStyle(.tint)

            VStack(alignment: .leading, spacing: 2) {
                Text(doc.displayName).font(.headline)
                Text(shortDate(doc.createdAt))
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            Menu {
                Button(S.preview) { onTap() }
                Button(S.replace) { onReplace() }
                Button(role: .destructive) { onDelete() } label: { Text(S.delete) }
            } label: {
                Image(systemName: "ellipsis.circle")
                    .font(.system(size: 20))
            }
        }
        .padding(12)
        .background(.ultraThinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
        .onTapGesture { onTap() }
    }

    private func shortDate(_ t: TimeInterval) -> String {
        let d = Date(timeIntervalSince1970: t)
        let f = DateFormatter()
        f.dateStyle = .medium
        f.timeStyle = .short
        return f.string(from: d)
    }
}

struct WorkerPassportNextStepView: View {
    let S: PCStrings
    let country: String
    let onUploadPassportNow: () -> Void
    let onImWorkingOnIt: () -> Void
    let onBack: () -> Void

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text(S.nextStepTitle)
                    .font(.system(size: 28, weight: .bold, design: .rounded))

                InfoCard(title: S.nextStepTitle, bodyText: S.needPassportBody(country: country), icon: "checkmark.shield")
                InfoCard(title: S.whatToDoNowTitle, bodyText: S.whatToDoNowBody, icon: "list.bullet.rectangle")

                PCPrimaryButton(title: S.iHaveItUpload, systemImage: "square.and.arrow.up") { onUploadPassportNow() }
                PCSecondaryButton(title: S.workingOnIt, systemImage: "clock") { onImWorkingOnIt() }
                PCSecondaryButton(title: S.backBtn, systemImage: "chevron.left") { onBack() }
            }
            .padding(18)
        }
    }
}

struct WorkerWaitingView: View {
    let S: PCStrings
    let onUploadPassport: () -> Void
    let onBackHome: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(S.waitingTitle)
                .font(.system(size: 28, weight: .bold, design: .rounded))

            InfoCard(title: S.savedTitle, bodyText: S.savedBody, icon: "tray.full")

            PCPrimaryButton(title: (S.lang == .es ? "Subir pasaporte" : "Upload passport"),
                            systemImage: "square.and.arrow.up") { onUploadPassport() }
            PCSecondaryButton(title: S.homeBtn, systemImage: "house") { onBackHome() }

            Spacer()
        }
        .padding(18)
    }
}

struct WorkerJobSummaryView: View {
    let S: PCStrings
    let monthlyAllIn: Int
    let hoursPerWeek: Int
    let months: Int
    @Binding var worker: WorkerProfile

    let onAccept: () -> Void
    let onBack: () -> Void

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text(S.jobSummaryTitle)
                    .font(.system(size: 28, weight: .bold, design: .rounded))

                InfoCard(title: S.lockedConditionsTitle, bodyText: S.lockedConditionsBody(hours: hoursPerWeek, months: months, price: monthlyAllIn), icon: "lock")
                InfoCard(title: S.rightsTitle, bodyText: S.rightsBody, icon: "hand.raised.fill")

                Toggle(S.acceptToggle, isOn: $worker.understandsRights)
                    .padding(14)
                    .background(Color.black.opacity(0.04))
                    .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))

                PCPrimaryButton(title: S.acceptContinue, systemImage: "checkmark.seal", disabled: !worker.understandsRights) { onAccept() }
                PCSecondaryButton(title: S.backBtn, systemImage: "chevron.left") { onBack() }
            }
            .padding(18)
        }
    }
}

struct WorkerPacketReadyView: View {
    let S: PCStrings
    let onPreview: () -> Void
    let onBackHome: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(S.packetReadyTitle)
                .font(.system(size: 28, weight: .bold, design: .rounded))

            InfoCard(title: S.includesTitle, bodyText: S.includesBody, icon: "doc.on.doc")

            PCPrimaryButton(title: S.viewPacket, systemImage: "doc.text.magnifyingglass") { onPreview() }
            PCSecondaryButton(title: S.homeBtn, systemImage: "house") { onBackHome() }

            Spacer()
        }
        .padding(18)
    }
}

struct PacketPreviewView: View {
    let S: PCStrings
    let employer: EmployerAnswers
    let worker: WorkerProfile
    let monthlyAllIn: Int
    let hoursPerWeek: Int
    let months: Int

    let onBack: () -> Void
    let onBackHome: () -> Void

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text(S.previewTitle)
                    .font(.system(size: 28, weight: .bold, design: .rounded))

                InfoCard(title: S.previewDisclaimerTitle, bodyText: S.previewDisclaimerBody, icon: "exclamationmark.triangle")

                SectionCard(title: S.sectionPlan) {
                    Bullet(S.bulletPlan(price: monthlyAllIn))
                    Bullet(S.bulletHours(hours: hoursPerWeek))
                    Bullet(S.bulletMonths(months: months))
                }

                SectionCard(title: S.sectionChecklist) {
                    Bullet(S.checklist1)
                    Bullet(S.checklist2)
                    Bullet(S.checklist3)
                    Bullet(S.checklist4)
                }

                SectionCard(title: S.sectionDraft) {
                    Text(sampleContractText())
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                        .textSelection(.enabled)
                }

                SectionCard(title: S.sectionRights) {
                    Bullet(S.lang == .es ? "La trabajadora conserva su pasaporte." : "Worker keeps their passport.")
                    Bullet(S.lang == .es ? "Puede terminar el empleo en cualquier momento." : "Worker can end employment at any time.")
                    Bullet(S.lang == .es ? "Pago legal y horas claras." : "Legal pay and clear hours.")
                }

                PCPrimaryButton(title: S.backBtn, systemImage: "chevron.left") { onBack() }
                PCSecondaryButton(title: S.homeBtn, systemImage: "house") { onBackHome() }
            }
            .padding(18)
        }
    }

    private func sampleContractText() -> String {
        let benefitsLine: String
        if employer.receivesSSDIorVA == true {
            benefitsLine = (S.lang == .es)
            ? "El empleador recibe beneficios por discapacidad; el rol es asistencia personal/doméstica."
            : "Employer receives disability benefits; the role is personal/domestic assistance."
        } else {
            benefitsLine = (S.lang == .es)
            ? "El rol es asistencia personal/doméstica."
            : "The role is personal/domestic assistance."
        }

        let workerName = worker.fullName.isEmpty
        ? (S.lang == .es ? "(Nombre por completar)" : "(Name to be completed)")
        : worker.fullName

        return """
        \(S.lang == .es ? "CONTRATO (BORRADOR) — ASISTENCIA DOMÉSTICA/PERSONAL" : "AGREEMENT (DRAFT) — PERSONAL/DOMESTIC ASSISTANCE")

        \(S.lang == .es ? "Partes:" : "Parties:")
        - \(S.lang == .es ? "Empleador" : "Employer"): (User A)
        - \(S.lang == .es ? "Trabajadora" : "Worker"): \(workerName)

        \(S.lang == .es ? "Condiciones:" : "Terms:")
        - \(S.lang == .es ? "Horas" : "Hours"): \(hoursPerWeek) \(S.lang == .es ? "por semana" : "per week")
        - \(S.lang == .es ? "Duración prevista" : "Expected duration"): \(months) \(S.lang == .es ? "meses" : "months") (temporary)
        - \(S.lang == .es ? "Pago" : "Pay"): \(S.lang == .es ? "(mínimo legal o más, según jurisdicción)" : "(legal minimum or higher, depending on jurisdiction)")
        - \(S.lang == .es ? "Derechos" : "Rights"): \(S.lang == .es ? "La trabajadora conserva su pasaporte y puede terminar el empleo en cualquier momento." : "Worker keeps their passport and may end employment at any time.")
        - \(S.lang == .es ? "Propósito" : "Purpose"): \(benefitsLine)

        \(S.lang == .es ? "Nota:" : "Note:")
        - \(S.lang == .es ? "Este documento es preparación. La aprobación depende únicamente del gobierno." : "This is preparation only. Approval depends solely on the government.")
        """
    }
}

// MARK: - Document Preview

struct DocumentPreviewView: View {
    let S: PCStrings
    let doc: PCDocument?
    let onBack: () -> Void

    var body: some View {
        VStack(spacing: 12) {
            if let doc {
                Text(doc.displayName)
                    .font(.headline)
                    .padding(.top, 12)

                if doc.isPDF {
                    PDFKitRepresentedView(url: doc.fileURL)
                        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                        .padding(.horizontal, 12)
                        .padding(.bottom, 12)
                } else {
                    ImageViewer(url: doc.fileURL)
                        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                        .padding(.horizontal, 12)
                        .padding(.bottom, 12)
                }

            } else {
                Text(S.lang == .es ? "No hay documento seleccionado." : "No document selected.")
                    .foregroundStyle(.secondary)
            }

            PCPrimaryButton(title: S.backBtn, systemImage: "chevron.left") { onBack() }
                .padding(.horizontal, 18)
                .padding(.bottom, 16)
        }
    }
}

struct ImageViewer: View {
    let url: URL
    @State private var uiImage: UIImage? = nil

    var body: some View {
        Group {
            if let uiImage {
                Image(uiImage: uiImage)
                    .resizable()
                    .scaledToFit()
                    .background(Color.black.opacity(0.04))
            } else {
                ProgressView()
                    .onAppear {
                        uiImage = UIImage(contentsOfFile: url.path)
                    }
            }
        }
    }
}

struct PDFKitRepresentedView: UIViewRepresentable {
    let url: URL

    func makeUIView(context: Context) -> PDFView {
        let v = PDFView()
        v.autoScales = true
        v.displayMode = .singlePageContinuous
        v.displayDirection = .vertical
        v.usePageViewController(true)
        v.backgroundColor = UIColor.systemBackground
        return v
    }

    func updateUIView(_ uiView: PDFView, context: Context) {
        uiView.document = PDFDocument(url: url)
    }
}

// MARK: - Preview

#Preview {
    ContentView()
}
