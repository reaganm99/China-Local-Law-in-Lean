import Std

/- 《韶关市红色资源保护条例》
韶关市人民代表大会常务委员会 · 索引公布日 2022-12-02，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855675a52e6bdd
-/

namespace LocalLaw.«广东省».«韶关市».«韶关市红色资源保护条例»

/- 原文
第三条　本条例所称红色资源是指中国共产党领导的新民主主义革命时期、社会主义革命和建设时期、改革开放和社会主义现代化建设时期、中国特色社会主义新时代所形成的具有历史价值、教育意义、纪念意义的下列物质资源和精神资源：
（一）重要机构、会议、事件、战役、战斗有关的旧址遗址；
（二）重要人物和烈士的故居（旧居）、活动地、遗物、墓地；
（三）烈士陵园、骨灰堂、英名墙和纪念堂馆、碑亭、塔祠、塑像、广场等设施；
（四）重要著作、手稿、电文、报刊、录音、影像、文件、宣传品等文献资料；
（五）其他需要保护的红色资源。
-/

/- 红色资源的时期及价值条件。以符合列举时期及具有历史价值、教育意义和纪念意义为检查条件。 -/
def redResourceCriteria (coveredPeriod historicalValue educationalMeaning commemorativeMeaning : Bool) : Bool := coveredPeriod && historicalValue && educationalMeaning && commemorativeMeaning

theorem redResourceCriteria_rule (coveredPeriod historicalValue educationalMeaning commemorativeMeaning : Bool) (h : redResourceCriteria coveredPeriod historicalValue educationalMeaning commemorativeMeaning = true) :
    coveredPeriod = true := by
  simp [redResourceCriteria, Bool.and_eq_true] at h
  exact h.1.1.1

example : redResourceCriteria true true true true = true := by decide
example : redResourceCriteria false true true true = false := by decide

/- 原文
第二十四条　按下列规定确定不可移动红色资源保护责任人：
（一）国有红色资源，其使用人或者实际管理人为保护责任人；
（二）非国有红色资源，其所有人为保护责任人，所有人、使用人、实际管理人另有约定的，从其约定；
（三）所有人、使用人、实际管理人都不明确的红色资源，其所在地的镇（乡）人民政府或者街道办事处为保护责任人。
-/

/- 不可移动红色资源的兜底责任人。所有人、使用人、实际管理人均不明确时由所在地镇乡政府或者街道办事处负责。 -/
def localAuthorityFallback (ownerKnown userKnown managerKnown : Bool) : Bool :=
  !(ownerKnown || userKnown || managerKnown)

theorem known_owner_excludes_fallback (userKnown managerKnown : Bool) :
    localAuthorityFallback true userKnown managerKnown = false := by
  rfl

example : localAuthorityFallback false false false = true := by decide
example : localAuthorityFallback false true false = false := by decide

/- 原文
第二十七条　列入保护名录的不可移动红色资源及其保护范围内禁止下列行为：
1.  擅自拆除、改（扩）建红色资源；
2.  违法进行建设工程或者爆破、钻探、挖掘等作业的；
3.  违法存储易燃、易爆、放射性、腐蚀性物资等；
4.  刻划、涂污、损坏红色资源；
（五）擅自移动、涂改、损毁红色资源保护标志；
（六）损坏红色资源保护性设施；
（七）破坏红色资源风貌、有损红色资源氛围的经营、娱乐等活动；
（八）法律法规禁止的其他行为。
-/

/- 名录资源保护标志。在本条适用范围内擅自移动、涂改或损毁保护标志属于所列禁止行为。 -/
def prohibitedMarkerInterference (inProtectedScope unauthorizedMarkerInterference : Bool) : Bool := inProtectedScope && unauthorizedMarkerInterference

theorem prohibitedMarkerInterference_rule (inProtectedScope unauthorizedMarkerInterference : Bool) (h : prohibitedMarkerInterference inProtectedScope unauthorizedMarkerInterference = true) :
    inProtectedScope = true := by
  simp [prohibitedMarkerInterference, Bool.and_eq_true] at h
  exact h.1

example : prohibitedMarkerInterference true true = true := by decide
example : prohibitedMarkerInterference false true = false := by decide

end LocalLaw.«广东省».«韶关市».«韶关市红色资源保护条例»
