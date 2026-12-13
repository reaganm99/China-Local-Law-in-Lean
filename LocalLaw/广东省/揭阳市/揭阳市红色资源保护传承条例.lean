import Std

/- 《揭阳市红色资源保护传承条例》
揭阳市人民代表大会常务委员会 · 索引公布日 2021-08-02，施行日 2021-10-01
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b82a1a36d00c8
-/

namespace LocalLaw.«广东省».«揭阳市».«揭阳市红色资源保护传承条例»

/- 原文
第三条　本条例所称的红色资源，是指新民主主义革命时期以来，中国共产党团结带领人民在揭阳地区进行革命斗争和社会主义建设实践中所形成的，具有重要历史价值、教育意义、纪念意义的物质资源和精神资源。包括：
（一）重要机构、重要会议旧址；
（二）重要人物故居、旧居、活动地、墓地以及遗物；
（三）重要事件、重要战斗的遗址、遗迹；
（四）具有重要影响的烈士事迹发生地或者烈士墓地；
（五）反映革命历史、革命精神的纪念碑（塔、堂）等纪念建（构）筑物，以及重要档案、文献、手稿、声像资料和其他代表性可移动实物；
（六）见证社会主义建设和改革开放发展历程的重要历史事件标志地、展览馆、纪念设施等；
（七）法律、法规规定需要保护的其他红色资源。
-/

/- 形成背景与资源价值。在揭阳形成，并符合条例所列历史阶段、实践背景、价值意义及资源类型。 -/
def heritageDefinitionRule (inJieyang era practice historic educational commemorative resourceKind : Bool) : Bool :=
  inJieyang && era && practice && historic && educational && commemorative && resourceKind
theorem heritageDefinition (era practice historic educational commemorative kind : Bool) : heritageDefinitionRule false era practice historic educational commemorative kind = false := by
  simp [heritageDefinitionRule]
example : heritageDefinitionRule true true true true true true true = true := by decide
example : heritageDefinitionRule false true true true true true true = false := by decide

/- 原文
第二十八条　违反本条例第十九条第一项规定，刻划、涂污、损坏除文物、烈士纪念设施、历史建筑以外的红色资源的，由县级以上人民政府文化和旅游主管部门给予警告，责令恢复原状或者采取其他补救措施，可以并处二百元以下的罚款；构成违反治安管理行为的，由公安机关依法给予治安管理处罚；造成损失的，依法承担赔偿责任。
违反本条例第十九条第二项规定，刻划、涂污、损毁或者擅自移动、拆除红色资源保护标志的，由县级以上人民政府文化和旅游、退役军人事务、城市管理和综合执法等部门按照职责给予警告，责令恢复原状或者采取其他补救措施，可以并处二百元以下的罚款。
-/

/- 两款共同的行政处理。符合相应款构成要件时，给予警告并责令恢复或采取其他补救措施，可并处最高二百元罚款。 -/
def heritageRemedyRule (warning restoration otherRemedy : Bool) (fine : Option Nat) : Bool :=
  warning && (restoration || otherRemedy) && (match fine with | none => true | some yuan => decide (yuan ≤ 200))
theorem heritageRemedy (a b : Bool) (fine : Option Nat) : heritageRemedyRule false a b fine = false := by
  simp [heritageRemedyRule]
example : heritageRemedyRule true false true (some 200) = true := by decide
example : heritageRemedyRule true false true (some 201) = false := by decide

end LocalLaw.«广东省».«揭阳市».«揭阳市红色资源保护传承条例»
