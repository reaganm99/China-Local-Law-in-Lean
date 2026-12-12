import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《衡阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b870fac6b5b33
原文节选
第三十九条（节选）　市人民代表大会常务委员会应当编制年度立法计划，
编制文件
-/
def check_1085f4ddfce7_39 : Rule := ⟨.compile, "市人民代表大会常务委员会", "年度立法计划"⟩
theorem rule_1085f4ddfce7_39 (e : Evidence) :
    review check_1085f4ddfce7_39 e = .missing ↔ gap check_1085f4ddfce7_39 e :=
  gap_iff check_1085f4ddfce7_39 e
example : tests check_1085f4ddfce7_39 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《衡阳市农作物秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01aa5f2c7771
原文节选
第十二条（节选）　市、县（市、区）人民政府农业农村主管部门应当建立秸秆资源数据信息平台，
建立或设立事项
-/
def check_d9b303518fd9_12 : Rule := ⟨.establish, "市、县（市、区）人民政府农业农村主管部门", "秸秆资源数据信息平台"⟩
theorem rule_d9b303518fd9_12 (e : Evidence) :
    review check_d9b303518fd9_12 e = .missing ↔ gap check_d9b303518fd9_12 e :=
  gap_iff check_d9b303518fd9_12 e
example : tests check_d9b303518fd9_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《衡阳市南岳区综合管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186715f81414dc6
原文节选
第十二条（节选）　宗教活动场所应当建立消防安全和文物保护等管理制度，
建立或设立事项
-/
def check_9713ae27cae4_12 : Rule := ⟨.establish, "宗教活动场所", "消防安全和文物保护等管理制度"⟩
theorem rule_9713ae27cae4_12 (e : Evidence) :
    review check_9713ae27cae4_12 e = .missing ↔ gap check_9713ae27cae4_12 e :=
  gap_iff check_9713ae27cae4_12 e
example : tests check_9713ae27cae4_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《衡阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a9615fcdd4495
原文节选
第十二条（节选）　市人民政府应当建立历史文化名城保护名录制度，
建立或设立事项
-/
def check_691de0cbc7a1_12 : Rule := ⟨.establish, "市人民政府", "历史文化名城保护名录制度"⟩
theorem rule_691de0cbc7a1_12 (e : Evidence) :
    review check_691de0cbc7a1_12 e = .missing ↔ gap check_691de0cbc7a1_12 e :=
  gap_iff check_691de0cbc7a1_12 e
example : tests check_691de0cbc7a1_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《衡阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295fe46c36
原文节选
第三十六条（节选）　市、县（市、区）人民政府应当建立健全市容环境卫生信息共享机制和联动协调机制，
建立与健全事项
-/
def check_756c57fa6d76_36 : Rule := ⟨.both, "市、县（市、区）人民政府", "市容环境卫生信息共享机制和联动协调机制"⟩
theorem rule_756c57fa6d76_36 (e : Evidence) :
    review check_756c57fa6d76_36 e = .missing ↔ gap check_756c57fa6d76_36 e :=
  gap_iff check_756c57fa6d76_36 e
example : tests check_756c57fa6d76_36 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《衡阳市平安村社区建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df2dd5e2f3fee
原文节选
第三条（节选）　市、县（市、区）人民政府、乡（镇）人民政府、街道办事处应当制定社会风险防范制度，
制定文件
-/
def check_59f11169e48f_3 : Rule := ⟨.formulate, "市、县（市、区）人民政府、乡（镇）人民政府、街道办事处", "社会风险防范制度"⟩
theorem rule_59f11169e48f_3 (e : Evidence) :
    review check_59f11169e48f_3 e = .missing ↔ gap check_59f11169e48f_3 e :=
  gap_iff check_59f11169e48f_3 e
example : tests check_59f11169e48f_3 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《衡阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a28c8797ca3
原文节选
第二十条（节选）　市、县（市、区）人民政府应当建立扬尘污染防治联合执法机制，
建立或设立事项
-/
def check_0fa6217eeb6c_20 : Rule := ⟨.establish, "市、县（市、区）人民政府", "扬尘污染防治联合执法机制"⟩
theorem rule_0fa6217eeb6c_20 (e : Evidence) :
    review check_0fa6217eeb6c_20 e = .missing ↔ gap check_0fa6217eeb6c_20 e :=
  gap_iff check_0fa6217eeb6c_20 e
example : tests check_0fa6217eeb6c_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《衡阳市森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccd168abe12dc
原文节选
第六条（节选）　市、县（市、区）人民政府应当将森林火灾预测预警经费、森林防火物资储备经费、森林防火设施设备建设经费、扑救队伍和护林员经费等森林防火经费纳入本级预算。
纳入或列入事项
-/
def check_87b13c36a89b_6 : Rule := ⟨.includeIn "本级预算", "市、县（市、区）人民政府", "森林火灾预测预警经费、森林防火物资储备经费、森林防火设施设备建设经费、扑救队伍和护林员经费等森林防火经费"⟩
theorem rule_87b13c36a89b_6 (e : Evidence) :
    review check_87b13c36a89b_6 e = .missing ↔ gap check_87b13c36a89b_6 e :=
  gap_iff check_87b13c36a89b_6 e
example : tests check_87b13c36a89b_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《衡阳市违法建设防控与查处条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801782470d0613d4e
原文节选
第十二条（节选）　市、县（市、区）人民政府自然资源部门应当建立违法建设举报奖励制度，
建立或设立事项
-/
def check_bb257f50462f_12 : Rule := ⟨.establish, "市、县（市、区）人民政府自然资源部门", "违法建设举报奖励制度"⟩
theorem rule_bb257f50462f_12 (e : Evidence) :
    review check_bb257f50462f_12 e = .missing ↔ gap check_bb257f50462f_12 e :=
  gap_iff check_bb257f50462f_12 e
example : tests check_bb257f50462f_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《衡阳市违法建设防控与查处条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801782470d0613d4e
原文节选
第十三条（节选）　市、县（市、区）人民政府自然资源部门和乡（镇）人民政府、街道办事处应当建立违法建设日常巡查机制，
建立或设立事项
-/
def check_bb257f50462f_13 : Rule := ⟨.establish, "市、县（市、区）人民政府自然资源部门和乡（镇）人民政府、街道办事处", "违法建设日常巡查机制"⟩
theorem rule_bb257f50462f_13 (e : Evidence) :
    review check_bb257f50462f_13 e = .missing ↔ gap check_bb257f50462f_13 e :=
  gap_iff check_bb257f50462f_13 e
example : tests check_bb257f50462f_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
