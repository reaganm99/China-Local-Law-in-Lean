import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《锦州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9e01a779cb
原文节选
第四条（节选）　市、县（市、区）人民政府其他有关部门在各自职责范围内对大气污染防治工作实施监督管理。
职责分工事项
-/
def check_a29ee4c416a5_4 : Rule := ⟨.allocated, "市、县（市、区）人民政府其他有关部门", "对大气污染防治工作实施监督管理"⟩
theorem rule_a29ee4c416a5_4 (x : Record) :
    assess check_a29ee4c416a5_4 x = .missing ↔
      x.inScope check_a29ee4c416a5_4.office check_a29ee4c416a5_4.matter = .yes ∧
      allocation check_a29ee4c416a5_4 x = .yes ∧ x.performed check_a29ee4c416a5_4.office check_a29ee4c416a5_4.matter = .no :=
  missing_iff _ _
example : tests check_a29ee4c416a5_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《锦州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9eed8779db
原文节选
第三条（节选）　市、县（市、区）人民政府负责组织实施本行政区域文明行为促进工作；
直接负责事项
-/
def check_83f7e081f7a3_3 : Rule := ⟨.direct, "市、县（市、区）人民政府", "组织实施本行政区域文明行为促进工作"⟩
theorem rule_83f7e081f7a3_3 (x : Record) :
    assess check_83f7e081f7a3_3 x = .missing ↔
      x.inScope check_83f7e081f7a3_3.office check_83f7e081f7a3_3.matter = .yes ∧
      allocation check_83f7e081f7a3_3 x = .yes ∧ x.performed check_83f7e081f7a3_3.office check_83f7e081f7a3_3.matter = .no :=
  missing_iff _ _
example : tests check_83f7e081f7a3_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《锦州市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9f08dd79dc
原文节选
第四条（节选）　市人民政府生态环境主管部门负责本行政区域内畜禽养殖污染防治的统一监督管理工作；
直接负责事项
-/
def check_8141e4b42705_4 : Rule := ⟨.direct, "市人民政府生态环境主管部门", "本行政区域内畜禽养殖污染防治的统一监督管理工作"⟩
theorem rule_8141e4b42705_4 (x : Record) :
    assess check_8141e4b42705_4 x = .missing ↔
      x.inScope check_8141e4b42705_4.office check_8141e4b42705_4.matter = .yes ∧
      allocation check_8141e4b42705_4 x = .yes ∧ x.performed check_8141e4b42705_4.office check_8141e4b42705_4.matter = .no :=
  missing_iff _ _
example : tests check_8141e4b42705_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《锦州市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf84e93c81f2f
原文节选
第五条（节选）　市、县（市、区）人民政府文化旅游主管部门负责组织实施本行政区域内红色资源保护与传承工作。
直接负责事项
-/
def check_5de7790272c4_5 : Rule := ⟨.direct, "市、县（市、区）人民政府文化旅游主管部门", "组织实施本行政区域内红色资源保护与传承工作"⟩
theorem rule_5de7790272c4_5 (x : Record) :
    assess check_5de7790272c4_5 x = .missing ↔
      x.inScope check_5de7790272c4_5.office check_5de7790272c4_5.matter = .yes ∧
      allocation check_5de7790272c4_5 x = .yes ∧ x.performed check_5de7790272c4_5.office check_5de7790272c4_5.matter = .no :=
  missing_iff _ _
example : tests check_5de7790272c4_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《锦州市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf84e93c81f2f
原文节选
第八条（节选）　市人民政府文化旅游主管部门负责组织专家咨询委员会开展工作。
直接负责事项
-/
def check_5de7790272c4_8 : Rule := ⟨.direct, "市人民政府文化旅游主管部门", "组织专家咨询委员会开展工作"⟩
theorem rule_5de7790272c4_8 (x : Record) :
    assess check_5de7790272c4_8 x = .missing ↔
      x.inScope check_5de7790272c4_8.office check_5de7790272c4_8.matter = .yes ∧
      allocation check_5de7790272c4_8 x = .yes ∧ x.performed check_5de7790272c4_8.office check_5de7790272c4_8.matter = .no :=
  missing_iff _ _
example : tests check_5de7790272c4_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《锦州市违法建设治理规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d36578a3635a7
原文节选
第三条（节选）　公安、住房和城乡建设、市场监督管理、行政审批等部门按照各自职责做好违法建设治理相关工作。
职责分工事项
-/
def check_51c1307cb046_3 : Rule := ⟨.allocated, "公安、住房和城乡建设、市场监督管理、行政审批等部门", "做好违法建设治理相关工作"⟩
theorem rule_51c1307cb046_3 (x : Record) :
    assess check_51c1307cb046_3 x = .missing ↔
      x.inScope check_51c1307cb046_3.office check_51c1307cb046_3.matter = .yes ∧
      allocation check_51c1307cb046_3 x = .yes ∧ x.performed check_51c1307cb046_3.office check_51c1307cb046_3.matter = .no :=
  missing_iff _ _
example : tests check_51c1307cb046_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《锦州市锦凌水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfbc1beb0b2e
原文节选
第五条（节选）　水利、发展改革、公安、财政、自然资源、住房城乡建设、民政、交通运输、农业农村、林业草原、卫生健康、工业信息、文化旅游广电等部门按照各自职责，做好水源保护的相关工作。
职责分工事项
-/
def check_393c663015b8_5 : Rule := ⟨.allocated, "水利、发展改革、公安、财政、自然资源、住房城乡建设、民政、交通运输、农业农村、林业草原、卫生健康、工业信息、文化旅游广电等部门", "做好水源保护的相关工作"⟩
theorem rule_393c663015b8_5 (x : Record) :
    assess check_393c663015b8_5 x = .missing ↔
      x.inScope check_393c663015b8_5.office check_393c663015b8_5.matter = .yes ∧
      allocation check_393c663015b8_5 x = .yes ∧ x.performed check_393c663015b8_5.office check_393c663015b8_5.matter = .no :=
  missing_iff _ _
example : tests check_393c663015b8_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
