import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第十七条（节选）　基本农田保护范围，建设用地范围，基础设施和公共服务设施的布局和规模，耕地、河道水系、湿地、山林等自然资源和名胜古迹、历史建筑等历史文化遗产的保护、防灾减灾、节约和有效利用能源资源等应当作为乡、村庄规划的强制性内容。
义务限定核对·用途限定
-/
def check_74a9f6ad62ef_17 : Rule :=
  ⟨"基本农田保护范围，建设用地范围，基础设施和公共服务设施的布局和规模，耕地、河道水系、湿地、山林等自然资源和名胜古迹、历史建筑等历史文化遗产的保护、防灾减灾、节约和有效利用能源资源等应当", .purpose, "作为乡、村庄规划的强制性内容"⟩
theorem rule_74a9f6ad62ef_17 (e : Evidence) :
    (review check_74a9f6ad62ef_17 e = .matched ↔
      e.scope check_74a9f6ad62ef_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_74a9f6ad62ef_17.conduct = .yes ∧ e.qualification check_74a9f6ad62ef_17.aspect check_74a9f6ad62ef_17.conduct = .yes) ∧
    (review check_74a9f6ad62ef_17 e = .wrongQualification ↔
      e.scope check_74a9f6ad62ef_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_74a9f6ad62ef_17.conduct = .yes ∧ e.qualification check_74a9f6ad62ef_17.aspect check_74a9f6ad62ef_17.conduct = .no) :=
  outcomes check_74a9f6ad62ef_17 e
example : tests check_74a9f6ad62ef_17 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

/- 《哈尔滨市城市道路机动车停车泊位管理规定》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858515202d123b
原文节选
第四条（节选）　道路停车泊位应当坚持现实需要、便民为主、合理收费作调节，科学施划、公开确定、总量控制的原则。
义务限定核对·原则要求
-/
def check_cad4bcf4d01a_4 : Rule :=
  ⟨"道路停车泊位应当", .principle, "坚持现实需要、便民为主、合理收费作调节，科学施划、公开确定、总量控制的原则"⟩
theorem rule_cad4bcf4d01a_4 (e : Evidence) :
    (review check_cad4bcf4d01a_4 e = .matched ↔
      e.scope check_cad4bcf4d01a_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_cad4bcf4d01a_4.conduct = .yes ∧ e.qualification check_cad4bcf4d01a_4.aspect check_cad4bcf4d01a_4.conduct = .yes) ∧
    (review check_cad4bcf4d01a_4 e = .wrongQualification ↔
      e.scope check_cad4bcf4d01a_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_cad4bcf4d01a_4.conduct = .yes ∧ e.qualification check_cad4bcf4d01a_4.aspect check_cad4bcf4d01a_4.conduct = .no) :=
  outcomes check_cad4bcf4d01a_4 e
example : tests check_cad4bcf4d01a_4 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市寒冷季节室外劳动保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817bf35433017c210072971559
原文节选
第六条（节选）　用人单位应当向寒冷季节从事室外劳动岗位、工种的劳动者发放低温津贴，具体标准为每人每月不低于200元。
义务限定核对·接收方
-/
def check_9922a33d71d1_6 : Rule :=
  ⟨"用人单位应当", .recipient, "向寒冷季节从事室外劳动岗位、工种的劳动者发放低温津贴，具体标准为每人每月不低于200元"⟩
theorem rule_9922a33d71d1_6 (e : Evidence) :
    (review check_9922a33d71d1_6 e = .matched ↔
      e.scope check_9922a33d71d1_6.context = .yes ∧ e.linked = .yes ∧
      e.action check_9922a33d71d1_6.conduct = .yes ∧ e.qualification check_9922a33d71d1_6.aspect check_9922a33d71d1_6.conduct = .yes) ∧
    (review check_9922a33d71d1_6 e = .wrongQualification ↔
      e.scope check_9922a33d71d1_6.context = .yes ∧ e.linked = .yes ∧
      e.action check_9922a33d71d1_6.conduct = .yes ∧ e.qualification check_9922a33d71d1_6.aspect check_9922a33d71d1_6.conduct = .no) :=
  outcomes check_9922a33d71d1_6 e
example : tests check_9922a33d71d1_6 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市民营企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c20fa656a1797
原文节选
第九条（节选）　鼓励民营资本依法参与国有企业混合所有制改革，除国家规定应当由国有资本控股的领域外，允许民营资本控股。
义务限定核对·实施方
-/
def check_afde33c0db01_9 : Rule :=
  ⟨"鼓励民营资本依法参与国有企业混合所有制改革，除国家规定应当", .executor, "由国有资本控股的领域外，允许民营资本控股"⟩
theorem rule_afde33c0db01_9 (e : Evidence) :
    (review check_afde33c0db01_9 e = .matched ↔
      e.scope check_afde33c0db01_9.context = .yes ∧ e.linked = .yes ∧
      e.action check_afde33c0db01_9.conduct = .yes ∧ e.qualification check_afde33c0db01_9.aspect check_afde33c0db01_9.conduct = .yes) ∧
    (review check_afde33c0db01_9 e = .wrongQualification ↔
      e.scope check_afde33c0db01_9.context = .yes ∧ e.linked = .yes ∧
      e.action check_afde33c0db01_9.conduct = .yes ∧ e.qualification check_afde33c0db01_9.aspect check_afde33c0db01_9.conduct = .no) :=
  outcomes check_afde33c0db01_9 e
example : tests check_afde33c0db01_9 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab
原文节选
第二十九条（节选）　电梯的维护保养应当由电梯制造单位或者依法取得许可的安装、改造、修理单位进行。
义务限定核对·实施方
-/
def check_7772e4cc1411_29 : Rule :=
  ⟨"电梯的维护保养应当", .executor, "由电梯制造单位或者依法取得许可的安装、改造、修理单位进行"⟩
theorem rule_7772e4cc1411_29 (e : Evidence) :
    (review check_7772e4cc1411_29 e = .matched ↔
      e.scope check_7772e4cc1411_29.context = .yes ∧ e.linked = .yes ∧
      e.action check_7772e4cc1411_29.conduct = .yes ∧ e.qualification check_7772e4cc1411_29.aspect check_7772e4cc1411_29.conduct = .yes) ∧
    (review check_7772e4cc1411_29 e = .wrongQualification ↔
      e.scope check_7772e4cc1411_29.context = .yes ∧ e.linked = .yes ∧
      e.action check_7772e4cc1411_29.conduct = .yes ∧ e.qualification check_7772e4cc1411_29.aspect check_7772e4cc1411_29.conduct = .no) :=
  outcomes check_7772e4cc1411_29 e
example : tests check_7772e4cc1411_29 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
