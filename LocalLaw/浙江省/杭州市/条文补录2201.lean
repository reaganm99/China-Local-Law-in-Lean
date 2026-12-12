import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《杭州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900b22afd284a
原文节选
第四十条（节选）　市级传统村落申报、认定的具体办法由市人民政府制定。
制定编制主体
-/
def check_b5495c42a799_40 : Rule := ⟨"市级传统村落申报、认定的具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_b5495c42a799_40 (e : Evidence) :
    review check_b5495c42a799_40 e = .missing ↔ gap check_b5495c42a799_40 e :=
  gap_iff check_b5495c42a799_40 e
example : tests check_b5495c42a799_40 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市会展业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d981670de
原文节选
第十一条（节选）　非政府举办的重大会展活动的扶持补助，由举办单位提出申请，
制定编制主体
-/
def check_4334ea68a10f_11 : Rule := ⟨"非政府举办的重大会展活动的扶持补助，", "举办单位", .prepare, "提出申请", false, false⟩
theorem rule_4334ea68a10f_11 (e : Evidence) :
    review check_4334ea68a10f_11 e = .missing ↔ gap check_4334ea68a10f_11 e :=
  gap_iff check_4334ea68a10f_11 e
example : tests check_4334ea68a10f_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市全民健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91f19ffe50b8
原文节选
第四十条（节选）　健康影响评估具体办法由市人民政府制定。
制定编制主体
-/
def check_f7979d994ea1_40 : Rule := ⟨"健康影响评估具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_f7979d994ea1_40 (e : Evidence) :
    review check_f7979d994ea1_40 e = .missing ↔ gap check_f7979d994ea1_40 e :=
  gap_iff check_f7979d994ea1_40 e
example : tests check_f7979d994ea1_40 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301670727af52145f
原文节选
第六条（节选）　限制吸烟的具体期限和吸烟区（室）的设置要求由市人民政府规定。
制定编制主体
-/
def check_7fbaf7880c02_6 : Rule := ⟨"限制吸烟的具体期限和吸烟区（室）的设置要求", "市人民政府", .prepare, "规定", false, false⟩
theorem rule_7fbaf7880c02_6 (e : Evidence) :
    review check_7fbaf7880c02_6 e = .missing ↔ gap check_7fbaf7880c02_6 e :=
  gap_iff check_7fbaf7880c02_6 e
example : tests check_7fbaf7880c02_6 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbef81bf9
原文节选
第二条（节选）　公园的具体名录由市人民政府公布。
公告发布主体
-/
def check_f8c0ebd8656b_2 : Rule := ⟨"公园的具体名录", "市人民政府", .publish, "公布", false, false⟩
theorem rule_f8c0ebd8656b_2 (e : Evidence) :
    review check_f8c0ebd8656b_2 e = .missing ↔ gap check_f8c0ebd8656b_2 e :=
  gap_iff check_f8c0ebd8656b_2 e
example : tests check_f8c0ebd8656b_2 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbef81bf9
原文节选
第二十五条（节选）　经市人民政府批准，公园内举办的重大活动需要实行收费或提高公园门票价格的，由物价行政主管部门核定。
决定审批主体
-/
def check_f8c0ebd8656b_25 : Rule := ⟨"经市人民政府批准，公园内举办的重大活动需要实行收费或提高公园门票价格的，", "物价行政主管部门", .decide, "核定", false, false⟩
theorem rule_f8c0ebd8656b_25 (e : Evidence) :
    review check_f8c0ebd8656b_25 e = .missing ↔ gap check_f8c0ebd8656b_25 e :=
  gap_iff check_f8c0ebd8656b_25 e
example : tests check_f8c0ebd8656b_25 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd1292d95
原文节选
第八条（节选）　现有城市道路规划与公路规划不协调的，由本级人民政府组织协调修改。
组织实施主体
-/
def check_a731c7e7d414_8 : Rule := ⟨"现有城市道路规划与公路规划不协调的，", "本级人民政府", .organize, "组织协调修改", false, false⟩
theorem rule_a731c7e7d414_8 (e : Evidence) :
    review check_a731c7e7d414_8 e = .missing ↔ gap check_a731c7e7d414_8 e :=
  gap_iff check_a731c7e7d414_8 e
example : tests check_a731c7e7d414_8 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd1292d95
原文节选
第十六条（节选）　村道的养护由乡级人民政府统筹村道所在地的村民委员会共同组织实施。
组织实施主体
-/
def check_a731c7e7d414_16 : Rule := ⟨"村道的养护", "乡级人民政府", .organize, "统筹村道所在地的村民委员会共同组织实施", false, false⟩
theorem rule_a731c7e7d414_16 (e : Evidence) :
    review check_a731c7e7d414_16 e = .missing ↔ gap check_a731c7e7d414_16 e :=
  gap_iff check_a731c7e7d414_16 e
example : tests check_a731c7e7d414_16 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd1292d95
原文节选
第二十八条（节选）　新建、改建公路致使相关公路的交通标志标线需要改动的，经公路管理机构同意，由新建、改建公路的建设单位负责实施。
办理管理主体
-/
def check_a731c7e7d414_28 : Rule := ⟨"新建、改建公路致使相关公路的交通标志标线需要改动的，经公路管理机构同意，", "新建、改建公路的建设单位", .administer, "负责实施", false, false⟩
theorem rule_a731c7e7d414_28 (e : Evidence) :
    review check_a731c7e7d414_28 e = .missing ↔ gap check_a731c7e7d414_28 e :=
  gap_iff check_a731c7e7d414_28 e
example : tests check_a731c7e7d414_28 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5300475b632c
原文节选
第十二条（节选）　乡道规划、村道规划由区、县（市）交通运输主管部门协助乡镇人民政府编制，
制定编制主体
-/
def check_70255d153d62_12 : Rule := ⟨"乡道规划、村道规划", "区、县（市）交通运输主管部门协助乡镇人民政府", .prepare, "编制", false, false⟩
theorem rule_70255d153d62_12 (e : Evidence) :
    review check_70255d153d62_12 e = .missing ↔ gap check_70255d153d62_12 e :=
  gap_iff check_70255d153d62_12 e
example : tests check_70255d153d62_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5300475b632c
原文节选
第十四条（节选）　农村公路建设用地纳入用地计划，由市、县（市）人民政府统筹安排。
组织实施主体
-/
def check_70255d153d62_14 : Rule := ⟨"农村公路建设用地纳入用地计划，", "市、县（市）人民政府", .organize, "统筹安排", false, false⟩
theorem rule_70255d153d62_14 (e : Evidence) :
    review check_70255d153d62_14 e = .missing ↔ gap check_70255d153d62_14 e :=
  gap_iff check_70255d153d62_14 e
example : tests check_70255d153d62_14 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8af66d26803
原文节选
第三十条（节选）　具体办法由市人民政府依法另行规定。
制定编制主体
-/
def check_054605e2efb7_30 : Rule := ⟨"具体办法", "市人民政府", .prepare, "规定", true, true⟩
theorem rule_054605e2efb7_30 (e : Evidence) :
    review check_054605e2efb7_30 e = .missing ↔ gap check_054605e2efb7_30 e :=
  gap_iff check_054605e2efb7_30 e
example : tests check_054605e2efb7_30 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市土地管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecceac2c8d
原文节选
第九条（节选）　根据土地利用总体规划、土地利用年度计划和城市建设用地近期规划可转为建设用地的农用地，由土地行政主管部门组织收购，
组织实施主体
-/
def check_05bb26118c4f_9 : Rule := ⟨"根据土地利用总体规划、土地利用年度计划和城市建设用地近期规划可转为建设用地的农用地，", "土地行政主管部门", .organize, "组织收购", false, false⟩
theorem rule_05bb26118c4f_9 (e : Evidence) :
    review check_05bb26118c4f_9 e = .missing ↔ gap check_05bb26118c4f_9 e :=
  gap_iff check_05bb26118c4f_9 e
example : tests check_05bb26118c4f_9 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市土地管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecceac2c8d
原文节选
第二十五条（节选）　农村集体所有的建设用地有偿使用的办法，由市人民政府另行规定。
制定编制主体
-/
def check_05bb26118c4f_25 : Rule := ⟨"农村集体所有的建设用地有偿使用的办法，", "市人民政府", .prepare, "规定", false, true⟩
theorem rule_05bb26118c4f_25 (e : Evidence) :
    review check_05bb26118c4f_25 e = .missing ↔ gap check_05bb26118c4f_25 e :=
  gap_iff check_05bb26118c4f_25 e
example : tests check_05bb26118c4f_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8412438d5
原文节选
第八条（节选）　地名有偿使用的具体办法，由市人民政府另行规定。
制定编制主体
-/
def check_de0b118bafec_8 : Rule := ⟨"地名有偿使用的具体办法，", "市人民政府", .prepare, "规定", false, true⟩
theorem rule_de0b118bafec_8 (e : Evidence) :
    review check_de0b118bafec_8 e = .missing ↔ gap check_de0b118bafec_8 e :=
  gap_iff check_de0b118bafec_8 e
example : tests check_de0b118bafec_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8412438d5
原文节选
第十二条（节选）　县（市）范围内的居住区名称，由镇人民政府报县（市）人民政府审批。
决定审批主体
-/
def check_de0b118bafec_12 : Rule := ⟨"县（市）范围内的居住区名称，", "镇人民政府报县（市）人民政府", .decide, "审批", false, false⟩
theorem rule_de0b118bafec_12 (e : Evidence) :
    review check_de0b118bafec_12 e = .missing ↔ gap check_de0b118bafec_12 e :=
  gap_iff check_de0b118bafec_12 e
example : tests check_de0b118bafec_12 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8412438d5
原文节选
第十五条（节选）　海塘、江堤名称，由市水行政主管部门征求市地名主管部门意见后报市人民政府审批。
决定审批主体
-/
def check_de0b118bafec_15 : Rule := ⟨"海塘、江堤名称，", "市水行政主管部门征求市地名主管部门意见后报市人民政府", .decide, "审批", false, false⟩
theorem rule_de0b118bafec_15 (e : Evidence) :
    review check_de0b118bafec_15 e = .missing ↔ gap check_de0b118bafec_15 e :=
  gap_iff check_de0b118bafec_15 e
example : tests check_de0b118bafec_15 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8412438d5
原文节选
第十六条（节选）　县（市）范围内的建筑物、构筑物需要使用名称的，由建设单位或产权所有人征求县（市）地名主管部门意见后报县（市）人民政府审批。
决定审批主体
-/
def check_de0b118bafec_16 : Rule := ⟨"县（市）范围内的建筑物、构筑物需要使用名称的，", "建设单位或产权所有人征求县（市）地名主管部门意见后报县（市）人民政府", .decide, "审批", false, false⟩
theorem rule_de0b118bafec_16 (e : Evidence) :
    review check_de0b118bafec_16 e = .missing ↔ gap check_de0b118bafec_16 e :=
  gap_iff check_de0b118bafec_16 e
example : tests check_de0b118bafec_16 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8412438d5
原文节选
第十七条（节选）　具有地名意义的农场、林场、渔场、专业市场等名称，由有关主管部门报市、县（市）地名主管部门审批。
决定审批主体
-/
def check_de0b118bafec_17 : Rule := ⟨"具有地名意义的农场、林场、渔场、专业市场等名称，", "有关主管部门报市、县（市）地名主管部门", .decide, "审批", false, false⟩
theorem rule_de0b118bafec_17 (e : Evidence) :
    review check_de0b118bafec_17 e = .missing ↔ gap check_de0b118bafec_17 e :=
  gap_iff check_de0b118bafec_17 e
example : tests check_de0b118bafec_17 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c43ff1b89
原文节选
第八条（节选）　对在城市供水、节约用水工作中作出显著成绩的单位和个人，由市人民政府给予奖励。
办理管理主体
-/
def check_0d59ff57251f_8 : Rule := ⟨"对在城市供水、节约用水工作中作出显著成绩的单位和个人，", "市人民政府", .administer, "给予奖励", false, false⟩
theorem rule_0d59ff57251f_8 (e : Evidence) :
    review check_0d59ff57251f_8 e = .missing ↔ gap check_0d59ff57251f_8 e :=
  gap_iff check_0d59ff57251f_8 e
example : tests check_0d59ff57251f_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c43ff1b89
原文节选
第三十二条（节选）　推进居民住宅区的二次供水设施专业化管理，实现供水抄表到户，具体办法由市人民政府另行制定。
制定编制主体
-/
def check_0d59ff57251f_32 : Rule := ⟨"推进居民住宅区的二次供水设施专业化管理，实现供水抄表到户，具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_0d59ff57251f_32 (e : Evidence) :
    review check_0d59ff57251f_32 e = .missing ↔ gap check_0d59ff57251f_32 e :=
  gap_iff check_0d59ff57251f_32 e
example : tests check_0d59ff57251f_32 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853a36a1339
原文节选
第十条（节选）　具体办法由市人民政府另行制定。
制定编制主体
-/
def check_1b4dd39acc1e_10 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_1b4dd39acc1e_10 (e : Evidence) :
    review check_1b4dd39acc1e_10 e = .missing ↔ gap check_1b4dd39acc1e_10 e :=
  gap_iff check_1b4dd39acc1e_10 e
example : tests check_1b4dd39acc1e_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecb16e2c6d
原文节选
第二十九条（节选）　市和区、县（市）人民政府设立学前教育专项资金，用于各类学前教育机构的建设、租赁、开办以及教师待遇、培训等资金补助及奖励，具体办法由市人民政府另行制定。
制定编制主体
-/
def check_6414920be96c_29 : Rule := ⟨"市和区、县（市）人民政府设立学前教育专项资金，用于各类学前教育机构的建设、租赁、开办以及教师待遇、培训等资金补助及奖励，具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_6414920be96c_29 (e : Evidence) :
    review check_6414920be96c_29 e = .missing ↔ gap check_6414920be96c_29 e :=
  gap_iff check_6414920be96c_29 e
example : tests check_6414920be96c_29 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecb16e2c6d
原文节选
第三十一条（节选）　民办学前教育机构收取费用的项目和标准由民办学前教育机构制定，
制定编制主体
-/
def check_6414920be96c_31 : Rule := ⟨"民办学前教育机构收取费用的项目和标准", "民办学前教育机构", .prepare, "制定", false, false⟩
theorem rule_6414920be96c_31 (e : Evidence) :
    review check_6414920be96c_31 e = .missing ↔ gap check_6414920be96c_31 e :=
  gap_iff check_6414920be96c_31 e
example : tests check_6414920be96c_31 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7a2b93829
原文节选
第十六条（节选）　居民委员会成员因故出缺的，由居民委员会提出补选人选，
制定编制主体
-/
def check_ce621314ae84_16 : Rule := ⟨"居民委员会成员因故出缺的，", "居民委员会", .prepare, "提出补选人选", false, false⟩
theorem rule_ce621314ae84_16 (e : Evidence) :
    review check_ce621314ae84_16 e = .missing ↔ gap check_ce621314ae84_16 e :=
  gap_iff check_ce621314ae84_16 e
example : tests check_ce621314ae84_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7a2b93829
原文节选
第二十四条（节选）　居民委员会下属各委员会成员的任免，由居民委员会决定。
决定审批主体
-/
def check_ce621314ae84_24 : Rule := ⟨"居民委员会下属各委员会成员的任免，", "居民委员会", .decide, "决定", false, false⟩
theorem rule_ce621314ae84_24 (e : Evidence) :
    review check_ce621314ae84_24 e = .missing ↔ gap check_ce621314ae84_24 e :=
  gap_iff check_ce621314ae84_24 e
example : tests check_ce621314ae84_24 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7a2b93829
原文节选
第三十五条（节选）　所需经费，由要求协助的部门提供。
办理管理主体
-/
def check_ce621314ae84_35 : Rule := ⟨"所需经费，", "要求协助的部门", .administer, "提供", false, false⟩
theorem rule_ce621314ae84_35 (e : Evidence) :
    review check_ce621314ae84_35 e = .missing ↔ gap check_ce621314ae84_35 e :=
  gap_iff check_ce621314ae84_35 e
example : tests check_ce621314ae84_35 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市居住区配套设施建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd87a2d9d
原文节选
第二十四条（节选）　保养期内的管养费用由开发建设单位承担，
办理管理主体
-/
def check_19a52761a995_24 : Rule := ⟨"保养期内的管养费用", "开发建设单位", .administer, "承担", false, false⟩
theorem rule_19a52761a995_24 (e : Evidence) :
    review check_19a52761a995_24 e = .missing ↔ gap check_19a52761a995_24 e :=
  gap_iff check_19a52761a995_24 e
example : tests check_19a52761a995_24 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec94422c4d
原文节选
第十一条（节选）　具体办法由市总工会另行制定。
制定编制主体
-/
def check_b19ab68d1b0c_11 : Rule := ⟨"具体办法", "市总工会", .prepare, "制定", false, true⟩
theorem rule_b19ab68d1b0c_11 (e : Evidence) :
    review check_b19ab68d1b0c_11 e = .missing ↔ gap check_b19ab68d1b0c_11 e :=
  gap_iff check_b19ab68d1b0c_11 e
example : tests check_b19ab68d1b0c_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda6142d62
原文节选
第五十一条（节选）　房屋拆除施工安全监督管理办法由市人民政府另行制定。
制定编制主体
-/
def check_9068ab1e158f_51 : Rule := ⟨"房屋拆除施工安全监督管理办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_9068ab1e158f_51 (e : Evidence) :
    review check_9068ab1e158f_51 e = .missing ↔ gap check_9068ab1e158f_51 e :=
  gap_iff check_9068ab1e158f_51 e
example : tests check_9068ab1e158f_51 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed60342d20
原文节选
第二十三条（节选）　搬家补贴费、临时过渡费的标准和计发办法，由市人民政府规定。
制定编制主体
-/
def check_ba0a3112b7a6_23 : Rule := ⟨"搬家补贴费、临时过渡费的标准和计发办法，", "市人民政府", .prepare, "规定", false, false⟩
theorem rule_ba0a3112b7a6_23 (e : Evidence) :
    review check_ba0a3112b7a6_23 e = .missing ↔ gap check_ba0a3112b7a6_23 e :=
  gap_iff check_ba0a3112b7a6_23 e
example : tests check_ba0a3112b7a6_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市户外广告设施和招牌指示牌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed59be2d1c
原文节选
第八条（节选）　具体要求由市人民政府规定。
制定编制主体
-/
def check_614877fca674_8 : Rule := ⟨"具体要求", "市人民政府", .prepare, "规定", false, false⟩
theorem rule_614877fca674_8 (e : Evidence) :
    review check_614877fca674_8 e = .missing ↔ gap check_614877fca674_8 e :=
  gap_iff check_614877fca674_8 e
example : tests check_614877fca674_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市户外广告设施和招牌指示牌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed59be2d1c
原文节选
第二十一条（节选）　市区内公共场地、公共设施户外商业广告设施的使用权出让由市市容环卫主管部门负责组织实施。
办理管理主体
-/
def check_614877fca674_21 : Rule := ⟨"市区内公共场地、公共设施户外商业广告设施的使用权出让", "市市容环卫主管部门", .administer, "负责组织实施", false, false⟩
theorem rule_614877fca674_21 (e : Evidence) :
    review check_614877fca674_21 e = .missing ↔ gap check_614877fca674_21 e :=
  gap_iff check_614877fca674_21 e
example : tests check_614877fca674_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019449caa21672ff
原文节选
第二十二条（节选）　依法确定的政府投资年度计划，由市发展和改革部门组织实施。
组织实施主体
-/
def check_97a4c46834ed_22 : Rule := ⟨"依法确定的政府投资年度计划，", "市发展和改革部门", .organize, "组织实施", false, false⟩
theorem rule_97a4c46834ed_22 (e : Evidence) :
    review check_97a4c46834ed_22 e = .missing ↔ gap check_97a4c46834ed_22 e :=
  gap_iff check_97a4c46834ed_22 e
example : tests check_97a4c46834ed_22 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019449caa21672ff
原文节选
第三十三条（节选）　政府投资项目竣工验收具体办法由市发展和改革部门另行制定。
制定编制主体
-/
def check_97a4c46834ed_33 : Rule := ⟨"政府投资项目竣工验收具体办法", "市发展和改革部门", .prepare, "制定", false, true⟩
theorem rule_97a4c46834ed_33 (e : Evidence) :
    review check_97a4c46834ed_33 e = .missing ↔ gap check_97a4c46834ed_33 e :=
  gap_iff check_97a4c46834ed_33 e
example : tests check_97a4c46834ed_33 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65
原文节选
第二十九条（节选）　具体办法由市人民政府另行制定。
制定编制主体
-/
def check_03816d55ea45_29 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_03816d55ea45_29 (e : Evidence) :
    review check_03816d55ea45_29 e = .missing ↔ gap check_03816d55ea45_29 e :=
  gap_iff check_03816d55ea45_29 e
example : tests check_03816d55ea45_29 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd6b9b3e6d
原文节选
第二十二条（节选）　法律援助机构之间因管辖发生争议的，由市司法行政部门所属法律援助机构决定。
决定审批主体
-/
def check_d8f27f9cc890_22 : Rule := ⟨"法律援助机构之间因管辖发生争议的，", "市司法行政部门所属法律援助机构", .decide, "决定", false, false⟩
theorem rule_d8f27f9cc890_22 (e : Evidence) :
    review check_d8f27f9cc890_22 e = .missing ↔ gap check_d8f27f9cc890_22 e :=
  gap_iff check_d8f27f9cc890_22 e
example : tests check_d8f27f9cc890_22 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市流动人口服务管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbd40dd3595b
原文节选
第二十四条（节选）　居住证积分管理办法由市人民政府另行制定。
制定编制主体
-/
def check_d2bfdacd0b66_24 : Rule := ⟨"居住证积分管理办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_d2bfdacd0b66_24 (e : Evidence) :
    review check_d2bfdacd0b66_24 e = .missing ↔ gap check_d2bfdacd0b66_24 e :=
  gap_iff check_d2bfdacd0b66_24 e
example : tests check_d2bfdacd0b66_24 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e593b1604e91
原文节选
第十三条（节选）　具体划分办法由市人民政府另行制定。
制定编制主体
-/
def check_c2bb5514f5c1_13 : Rule := ⟨"具体划分办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_c2bb5514f5c1_13 (e : Evidence) :
    review check_c2bb5514f5c1_13 e = .missing ↔ gap check_c2bb5514f5c1_13 e :=
  gap_iff check_c2bb5514f5c1_13 e
example : tests check_c2bb5514f5c1_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128531d3912bf
原文节选
第十六条（节选）　具体标准由市人民政府另行规定。
制定编制主体
-/
def check_e7f66d2f8b24_16 : Rule := ⟨"具体标准", "市人民政府", .prepare, "规定", false, true⟩
theorem rule_e7f66d2f8b24_16 (e : Evidence) :
    review check_e7f66d2f8b24_16 e = .missing ↔ gap check_e7f66d2f8b24_16 e :=
  gap_iff check_e7f66d2f8b24_16 e
example : tests check_e7f66d2f8b24_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文节选
第四十二条（节选）　物业管理委员会组建、运行的具体办法，由市人民政府另行制定。
制定编制主体
-/
def check_2b7f3803d975_42 : Rule := ⟨"物业管理委员会组建、运行的具体办法，", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_2b7f3803d975_42 (e : Evidence) :
    review check_2b7f3803d975_42 e = .missing ↔ gap check_2b7f3803d975_42 e :=
  gap_iff check_2b7f3803d975_42 e
example : tests check_2b7f3803d975_42 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第六十九条（节选）　市和区、县（市）人民政府依托一体化智能化公共数据平台构建生态文明领域数据资源体系，由数据资源主管部门统一管理。
办理管理主体
-/
def check_f0b4232fc984_69 : Rule := ⟨"市和区、县（市）人民政府依托一体化智能化公共数据平台构建生态文明领域数据资源体系，", "数据资源主管部门", .administer, "统一管理", false, false⟩
theorem rule_f0b4232fc984_69 (e : Evidence) :
    review check_f0b4232fc984_69 e = .missing ↔ gap check_f0b4232fc984_69 e :=
  gap_iff check_f0b4232fc984_69 e
example : tests check_f0b4232fc984_69 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bb405d84b28
原文节选
第三十一条（节选）　实行自我管理的住宅小区，由业主委员会负责；
办理管理主体
-/
def check_29d522835563_31 : Rule := ⟨"实行自我管理的住宅小区，", "业主委员会", .administer, "负责", false, false⟩
theorem rule_29d522835563_31 (e : Evidence) :
    review check_29d522835563_31 e = .missing ↔ gap check_29d522835563_31 e :=
  gap_iff check_29d522835563_31 e
example : tests check_29d522835563_31 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bb405d84b28
原文节选
第四十七条（节选）　具体办法由市人民政府制定。
制定编制主体
-/
def check_29d522835563_47 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_29d522835563_47 (e : Evidence) :
    review check_29d522835563_47 e = .missing ↔ gap check_29d522835563_47 e :=
  gap_iff check_29d522835563_47 e
example : tests check_29d522835563_47 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文节选
第七条（节选）　年度立法计划由常务委员会法制工作委员会负责编制，
办理管理主体
-/
def check_5a09125f22fb_7 : Rule := ⟨"年度立法计划", "常务委员会法制工作委员会", .administer, "负责编制", false, false⟩
theorem rule_5a09125f22fb_7 (e : Evidence) :
    review check_5a09125f22fb_7 e = .missing ↔ gap check_5a09125f22fb_7 e :=
  gap_iff check_5a09125f22fb_7 e
example : tests check_5a09125f22fb_7 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文节选
第六十五条（节选）　地方性法规之间对同一事项的新的一般规定与旧的特别规定不一致，不能确定如何适用时，由常务委员会裁决。
决定审批主体
-/
def check_5a09125f22fb_65 : Rule := ⟨"地方性法规之间对同一事项的新的一般规定与旧的特别规定不一致，不能确定如何适用时，", "常务委员会", .decide, "裁决", false, false⟩
theorem rule_5a09125f22fb_65 (e : Evidence) :
    review check_5a09125f22fb_65 e = .missing ↔ gap check_5a09125f22fb_65 e :=
  gap_iff check_5a09125f22fb_65 e
example : tests check_5a09125f22fb_65 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市钱塘江综合保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174ce4854b709e3
原文节选
第八条（节选）　市区范围的详细规划和城镇开发边界内的跨区、县（市）的核心区域、重点区域、一般区域的详细规划，由市规划和自然资源主管部门组织编制；
组织实施主体
-/
def check_151e28daca59_8 : Rule := ⟨"市区范围的详细规划和城镇开发边界内的跨区、县（市）的核心区域、重点区域、一般区域的详细规划，", "市规划和自然资源主管部门", .organize, "组织编制", false, false⟩
theorem rule_151e28daca59_8 (e : Evidence) :
    review check_151e28daca59_8 e = .missing ↔ gap check_151e28daca59_8 e :=
  gap_iff check_151e28daca59_8 e
example : tests check_151e28daca59_8 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市限制养犬规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cabaa1be9
原文节选
第六条（节选）　重点限养区与一般限养区的具体划分，由市人民政府确定。
决定审批主体
-/
def check_f08faaa45063_6 : Rule := ⟨"重点限养区与一般限养区的具体划分，", "市人民政府", .decide, "确定", false, false⟩
theorem rule_f08faaa45063_6 (e : Evidence) :
    review check_f08faaa45063_6 e = .missing ↔ gap check_f08faaa45063_6 e :=
  gap_iff check_f08faaa45063_6 e
example : tests check_f08faaa45063_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《杭州市非道路移动机械排气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f7ddf9243004
原文节选
第八条（节选）　本市依法实施非道路移动机械编码登记管理制度，具体办法由市生态环境主管部门根据国家和省的规定制定并组织实施，
组织实施主体
-/
def check_3e7d1a287ad5_8 : Rule := ⟨"本市依法实施非道路移动机械编码登记管理制度，具体办法", "市生态环境主管部门根据国家和省的规定制定并组织", .organize, "实施", false, false⟩
theorem rule_3e7d1a287ad5_8 (e : Evidence) :
    review check_3e7d1a287ad5_8 e = .missing ↔ gap check_3e7d1a287ad5_8 e :=
  gap_iff check_3e7d1a287ad5_8 e
example : tests check_3e7d1a287ad5_8 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《杭州老字号传承与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905da4968d52bf
原文节选
第十五条（节选）　杭州老字号标识、证书、牌匾式样以及使用规范由市商务主管部门规定。
制定编制主体
-/
def check_c161619ed6b6_15 : Rule := ⟨"杭州老字号标识、证书、牌匾式样以及使用规范", "市商务主管部门", .prepare, "规定", false, false⟩
theorem rule_c161619ed6b6_15 (e : Evidence) :
    review check_c161619ed6b6_15 e = .missing ↔ gap check_c161619ed6b6_15 e :=
  gap_iff check_c161619ed6b6_15 e
example : tests check_c161619ed6b6_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《杭州西湖文化景观保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a01e3703
原文节选
第八条（节选）　西湖文化景观遗产区、缓冲区的范围根据《杭州西湖文化景观保护管理规划》确定，由市人民政府公布。
公告发布主体
-/
def check_e0a9b96423fb_8 : Rule := ⟨"西湖文化景观遗产区、缓冲区的范围根据《杭州西湖文化景观保护管理规划》确定，", "市人民政府", .publish, "公布", false, false⟩
theorem rule_e0a9b96423fb_8 (e : Evidence) :
    review check_e0a9b96423fb_8 e = .missing ↔ gap check_e0a9b96423fb_8 e :=
  gap_iff check_e0a9b96423fb_8 e
example : tests check_e0a9b96423fb_8 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文节选
第十二条（节选）　风景区总体规划由市人民政府组织编制，
组织实施主体
-/
def check_c7039608f55f_12 : Rule := ⟨"风景区总体规划", "市人民政府", .organize, "组织编制", false, false⟩
theorem rule_c7039608f55f_12 (e : Evidence) :
    review check_c7039608f55f_12 e = .missing ↔ gap check_c7039608f55f_12 e :=
  gap_iff check_c7039608f55f_12 e
example : tests check_c7039608f55f_12 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文节选
第三十六条（节选）　建（构）筑物改建的具体办法由市人民政府另行规定。
制定编制主体
-/
def check_c7039608f55f_36 : Rule := ⟨"建（构）筑物改建的具体办法", "市人民政府", .prepare, "规定", false, true⟩
theorem rule_c7039608f55f_36 (e : Evidence) :
    review check_c7039608f55f_36 e = .missing ↔ gap check_c7039608f55f_36 e :=
  gap_iff check_c7039608f55f_36 e
example : tests check_c7039608f55f_36 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
