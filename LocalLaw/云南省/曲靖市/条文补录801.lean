import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《曲靖市万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b88f736b744e
原文节选
第十条（节选）　发展和改革、工业和信息化、公安、财政、自然资源、住房和城乡建设、交通运输、文化和旅游等部门在各自职责范围内，做好万峰湖保护工作。
职责分工事项
-/
def check_4495c8815c41_10 : Rule := ⟨.allocated, "发展和改革、工业和信息化、公安、财政、自然资源、住房和城乡建设、交通运输、文化和旅游等部门", "做好万峰湖保护工作"⟩
theorem rule_4495c8815c41_10 (x : Record) :
    assess check_4495c8815c41_10 x = .missing ↔
      x.inScope check_4495c8815c41_10.office check_4495c8815c41_10.matter = .yes ∧
      allocation check_4495c8815c41_10 x = .yes ∧ x.performed check_4495c8815c41_10.office check_4495c8815c41_10.matter = .no :=
  missing_iff _ _
example : tests check_4495c8815c41_10 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《曲靖市会泽历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0ba5898371ce
原文节选
第四条（节选）　会泽县人民政府负责名城保护的规划、管理、建设和利用工作；
直接负责事项
-/
def check_0fee583408cd_4 : Rule := ⟨.direct, "会泽县人民政府", "名城保护的规划、管理、建设和利用工作"⟩
theorem rule_0fee583408cd_4 (x : Record) :
    assess check_0fee583408cd_4 x = .missing ↔
      x.inScope check_0fee583408cd_4.office check_0fee583408cd_4.matter = .yes ∧
      allocation check_0fee583408cd_4 x = .yes ∧ x.performed check_0fee583408cd_4.office check_0fee583408cd_4.matter = .no :=
  missing_iff _ _
example : tests check_0fee583408cd_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《曲靖市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0595782a1587
原文节选
第五条（节选）　卫生健康行政主管部门负责推进本行政区域内的老年健康服务体系建设和医养结合工作。
直接负责事项
-/
def check_05e5cb713eb2_5 : Rule := ⟨.direct, "卫生健康行政主管部门", "推进本行政区域内的老年健康服务体系建设和医养结合工作"⟩
theorem rule_05e5cb713eb2_5 (x : Record) :
    assess check_05e5cb713eb2_5 x = .missing ↔
      x.inScope check_05e5cb713eb2_5.office check_05e5cb713eb2_5.matter = .yes ∧
      allocation check_05e5cb713eb2_5 x = .yes ∧ x.performed check_05e5cb713eb2_5.office check_05e5cb713eb2_5.matter = .no :=
  missing_iff _ _
example : tests check_05e5cb713eb2_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《曲靖市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad35154e1505
原文节选
第五条（节选）　县（市、区）城市综合管理部门负责本辖区内的城市管理综合行政执法工作。
直接负责事项
-/
def check_41f9608dc501_5 : Rule := ⟨.direct, "县（市、区）城市综合管理部门", "本辖区内的城市管理综合行政执法工作"⟩
theorem rule_41f9608dc501_5 (x : Record) :
    assess check_41f9608dc501_5 x = .missing ↔
      x.inScope check_41f9608dc501_5.office check_41f9608dc501_5.matter = .yes ∧
      allocation check_41f9608dc501_5 x = .yes ∧ x.performed check_41f9608dc501_5.office check_41f9608dc501_5.matter = .no :=
  missing_iff _ _
example : tests check_41f9608dc501_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《曲靖市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea52cb4f77e96
原文节选
第八条（节选）　公安机关负责建立完善人民调解与接报警对接分流、道路交通事故损害赔偿纠纷和轻微刑事案件的和解、调解工作机制；
直接负责事项
-/
def check_4a84919ae7a7_8 : Rule := ⟨.direct, "公安机关", "建立完善人民调解与接报警对接分流、道路交通事故损害赔偿纠纷和轻微刑事案件的和解、调解工作机制"⟩
theorem rule_4a84919ae7a7_8 (x : Record) :
    assess check_4a84919ae7a7_8 x = .missing ↔
      x.inScope check_4a84919ae7a7_8.office check_4a84919ae7a7_8.matter = .yes ∧
      allocation check_4a84919ae7a7_8 x = .yes ∧ x.performed check_4a84919ae7a7_8.office check_4a84919ae7a7_8.matter = .no :=
  missing_iff _ _
example : tests check_4a84919ae7a7_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《曲靖市建设工程施工现场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643add290976fc
原文节选
第四条（节选）　市住房城乡建设行政主管部门负责本市行政区域内施工现场的统一监督管理。
直接负责事项
-/
def check_cb872867fa85_4 : Rule := ⟨.direct, "市住房城乡建设行政主管部门", "本市行政区域内施工现场的统一监督管理"⟩
theorem rule_cb872867fa85_4 (x : Record) :
    assess check_cb872867fa85_4 x = .missing ↔
      x.inScope check_cb872867fa85_4.office check_cb872867fa85_4.matter = .yes ∧
      allocation check_cb872867fa85_4 x = .yes ∧ x.performed check_cb872867fa85_4.office check_cb872867fa85_4.matter = .no :=
  missing_iff _ _
example : tests check_cb872867fa85_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《曲靖市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12df3eefc522f
原文节选
第八条（节选）　退役军人事务部门负责与英雄烈士相关的红色资源保护利用工作。
直接负责事项
-/
def check_aa0101900a5b_8 : Rule := ⟨.direct, "退役军人事务部门", "与英雄烈士相关的红色资源保护利用工作"⟩
theorem rule_aa0101900a5b_8 (x : Record) :
    assess check_aa0101900a5b_8 x = .missing ↔
      x.inScope check_aa0101900a5b_8.office check_aa0101900a5b_8.matter = .yes ∧
      allocation check_aa0101900a5b_8 x = .yes ∧ x.performed check_aa0101900a5b_8.office check_aa0101900a5b_8.matter = .no :=
  missing_iff _ _
example : tests check_aa0101900a5b_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《曲靖市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c222eeb900a1
原文节选
第八条（节选）　市人民政府生态环境主管部门负责本行政区域内集中式饮用水水源地水环境保护和污染防治的统一监督管理。
直接负责事项
-/
def check_d30f74bd1776_8 : Rule := ⟨.direct, "市人民政府生态环境主管部门", "本行政区域内集中式饮用水水源地水环境保护和污染防治的统一监督管理"⟩
theorem rule_d30f74bd1776_8 (x : Record) :
    assess check_d30f74bd1776_8 x = .missing ↔
      x.inScope check_d30f74bd1776_8.office check_d30f74bd1776_8.matter = .yes ∧
      allocation check_d30f74bd1776_8 x = .yes ∧ x.performed check_d30f74bd1776_8.office check_d30f74bd1776_8.matter = .no :=
  missing_iff _ _
example : tests check_d30f74bd1776_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
