import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《新余市仙女湖水体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168dba2cb470d13
原文节选
第二十三条（节选）　环境保护主管部门接到报告后，应当及时向本级人民政府报告，并抄送有关部门。
条件下的两项义务
-/
def check_2b5c4e9dd3b9_23 : Branch := ⟨.dd, "环境保护主管部门接到报告后", "", "及时向本级人民政府报告", "抄送有关部门"⟩
theorem rule_2b5c4e9dd3b9_23 (e) :
    evaluate check_2b5c4e9dd3b9_23 e = .opposed ↔ Violated check_2b5c4e9dd3b9_23 e :=
  conflict_iff _ _
example : tests check_2b5c4e9dd3b9_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《新余市农村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2a89cad5414e
原文节选
第十四条（节选）　建设占用土地涉及农用地转为建设用地的，应当依法办理农用地转用审批手续；
分句条件义务
-/
def check_62e80ebdc2cd_14 : Branch := ⟨.d, "建设占用土地涉及农用地转为建设用地的", "", "依法办理农用地转用审批手续", ""⟩
theorem rule_62e80ebdc2cd_14 (e) :
    evaluate check_62e80ebdc2cd_14 e = .opposed ↔ Violated check_62e80ebdc2cd_14 e :=
  conflict_iff _ _
example : tests check_62e80ebdc2cd_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《新余市城乡供水一体化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13b7b85a0b77
原文节选
第七条（节选）　未经验收或者验收不合格的，不得投入使用。
分句条件禁止
-/
def check_869dfc596e89_7 : Branch := ⟨.b, "未经验收或者验收不合格的", "", "投入使用", ""⟩
theorem rule_869dfc596e89_7 (e) :
    evaluate check_869dfc596e89_7 e = .opposed ↔ Violated check_869dfc596e89_7 e :=
  conflict_iff _ _
example : tests check_869dfc596e89_7 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《新余市城乡供水一体化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13b7b85a0b77
原文节选
第十四条（节选）　改装、拆除或者迁移城市公共供水设施的，建设单位应当报经市、县（区）人民政府水行政主管部门和自然资源主管部门批准；
分句条件义务
-/
def check_869dfc596e89_14 : Branch := ⟨.d, "改装、拆除或者迁移城市公共供水设施的", "建设单位", "报经市、县（区）人民政府水行政主管部门和自然资源主管部门批准", ""⟩
theorem rule_869dfc596e89_14 (e) :
    evaluate check_869dfc596e89_14 e = .opposed ↔ Violated check_869dfc596e89_14 e :=
  conflict_iff _ _
example : tests check_869dfc596e89_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《新余市城乡供水一体化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13b7b85a0b77
原文节选
第十五条（节选）　造成损失的，责任人应当依法承担赔偿责任。
分句条件义务
-/
def check_869dfc596e89_15 : Branch := ⟨.d, "造成损失的", "责任人", "依法承担赔偿责任", ""⟩
theorem rule_869dfc596e89_15 (e) :
    evaluate check_869dfc596e89_15 e = .opposed ↔ Violated check_869dfc596e89_15 e :=
  conflict_iff _ _
example : tests check_869dfc596e89_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《新余市孔目江水体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e15ebac0628d
原文节选
第三十二条（节选）　不属于本部门职责范围的，应当及时移交有关部门处理。
分句条件义务
-/
def check_44f06a5d86ea_32 : Branch := ⟨.d, "不属于本部门职责范围的", "", "及时移交有关部门处理", ""⟩
theorem rule_44f06a5d86ea_32 (e) :
    evaluate check_44f06a5d86ea_32 e = .opposed ↔ Violated check_44f06a5d86ea_32 e :=
  conflict_iff _ _
example : tests check_44f06a5d86ea_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《新余市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c4c78be712c4
原文节选
第十七条（节选）　对难以判明是否已成年的，应当要求其出示身份证件。
分句条件义务
-/
def check_433548f44201_17 : Branch := ⟨.d, "对难以判明是否已成年的", "", "要求其出示身份证件", ""⟩
theorem rule_433548f44201_17 (e) :
    evaluate check_433548f44201_17 e = .opposed ↔ Violated check_433548f44201_17 e :=
  conflict_iff _ _
example : tests check_433548f44201_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《新余市颐养之家条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f52be348c3fa7
原文节选
第二十一条（节选）　颐养之家工作人员应当尊重入家老年人的人格尊严，不得侵害老年人的人身权和财产权等合法权益。
义务与禁止
-/
def check_0ea7872f2569_21 : Branch := ⟨.db, "", "颐养之家工作人员", "尊重入家老年人的人格尊严", "侵害老年人的人身权和财产权等合法权益"⟩
theorem rule_0ea7872f2569_21 (e) :
    evaluate check_0ea7872f2569_21 e = .opposed ↔ Violated check_0ea7872f2569_21 e :=
  conflict_iff _ _
example : tests check_0ea7872f2569_21 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement
