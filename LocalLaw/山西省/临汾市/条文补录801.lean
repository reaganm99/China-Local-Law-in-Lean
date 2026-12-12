import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《临汾市体育设施建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178017bab1d1de8
原文节选
第四条（节选）　市、县（市、区）人民政府体育主管部门负责本行政区域内体育设施的建设和管理工作。
直接负责事项
-/
def check_b331c9de7f92_4 : Rule := ⟨.direct, "市、县（市、区）人民政府体育主管部门", "本行政区域内体育设施的建设和管理工作"⟩
theorem rule_b331c9de7f92_4 (x : Record) :
    assess check_b331c9de7f92_4 x = .missing ↔
      x.inScope check_b331c9de7f92_4.office check_b331c9de7f92_4.matter = .yes ∧
      allocation check_b331c9de7f92_4 x = .yes ∧ x.performed check_b331c9de7f92_4.office check_b331c9de7f92_4.matter = .no :=
  missing_iff _ _
example : tests check_b331c9de7f92_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《临汾市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f53b35ea46337
原文节选
第三条（节选）　市、县（市、区）人民政府林业草原主管部门负责本辖区内国家湿地公园保护的指导、监督和管理。
直接负责事项
-/
def check_0cf21354c052_3 : Rule := ⟨.direct, "市、县（市、区）人民政府林业草原主管部门", "本辖区内国家湿地公园保护的指导、监督和管理"⟩
theorem rule_0cf21354c052_3 (x : Record) :
    assess check_0cf21354c052_3 x = .missing ↔
      x.inScope check_0cf21354c052_3.office check_0cf21354c052_3.matter = .yes ∧
      allocation check_0cf21354c052_3 x = .yes ∧ x.performed check_0cf21354c052_3.office check_0cf21354c052_3.matter = .no :=
  missing_iff _ _
example : tests check_0cf21354c052_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第十八条（节选）　常务委员会法制工作委员会负责编制立法规划和年度立法计划草案。
直接负责事项
-/
def check_832ca0ef4d41_18 : Rule := ⟨.direct, "常务委员会法制工作委员会", "编制立法规划和年度立法计划草案"⟩
theorem rule_832ca0ef4d41_18 (x : Record) :
    assess check_832ca0ef4d41_18 x = .missing ↔
      x.inScope check_832ca0ef4d41_18.office check_832ca0ef4d41_18.matter = .yes ∧
      allocation check_832ca0ef4d41_18 x = .yes ∧ x.performed check_832ca0ef4d41_18.office check_832ca0ef4d41_18.matter = .no :=
  missing_iff _ _
example : tests check_832ca0ef4d41_18 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第八十二条（节选）　常务委员会法制工作委员会负责市地方性法规的汇编、出版。
直接负责事项
-/
def check_832ca0ef4d41_82 : Rule := ⟨.direct, "常务委员会法制工作委员会", "市地方性法规的汇编、出版"⟩
theorem rule_832ca0ef4d41_82 (x : Record) :
    assess check_832ca0ef4d41_82 x = .missing ↔
      x.inScope check_832ca0ef4d41_82.office check_832ca0ef4d41_82.matter = .yes ∧
      allocation check_832ca0ef4d41_82 x = .yes ∧ x.performed check_832ca0ef4d41_82.office check_832ca0ef4d41_82.matter = .no :=
  missing_iff _ _
example : tests check_832ca0ef4d41_82 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《临汾市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e6ddb2b4238c9
原文节选
第五条（节选）　市、县（市、区）人民政府环境卫生主管部门负责统筹协调、督促指导、监督考核城市生活垃圾分类管理工作。
直接负责事项
-/
def check_fd6de7a768f1_5 : Rule := ⟨.direct, "市、县（市、区）人民政府环境卫生主管部门", "统筹协调、督促指导、监督考核城市生活垃圾分类管理工作"⟩
theorem rule_fd6de7a768f1_5 (x : Record) :
    assess check_fd6de7a768f1_5 x = .missing ↔
      x.inScope check_fd6de7a768f1_5.office check_fd6de7a768f1_5.matter = .yes ∧
      allocation check_fd6de7a768f1_5 x = .yes ∧ x.performed check_fd6de7a768f1_5.office check_fd6de7a768f1_5.matter = .no :=
  missing_iff _ _
example : tests check_fd6de7a768f1_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第五条（节选）　市、县（市、区）人民政府其他有关部门在各自职责范围内做好大气污染防治工作的监督管理。
职责分工事项
-/
def check_d442be7e0010_5 : Rule := ⟨.allocated, "市、县（市、区）人民政府其他有关部门", "做好大气污染防治工作的监督管理"⟩
theorem rule_d442be7e0010_5 (x : Record) :
    assess check_d442be7e0010_5 x = .missing ↔
      x.inScope check_d442be7e0010_5.office check_d442be7e0010_5.matter = .yes ∧
      allocation check_d442be7e0010_5 x = .yes ∧ x.performed check_d442be7e0010_5.office check_d442be7e0010_5.matter = .no :=
  missing_iff _ _
example : tests check_d442be7e0010_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《临汾市建筑工程施工扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239dc4002932
原文节选
第六条（节选）　市、县（市、区）人民政府规划和自然资源、城市管理、公安、交通运输、财政等行政主管部门按照各自职责，做好与建筑工程施工扬尘污染防治管理有关的其他工作。
职责分工事项
-/
def check_d3f127b8f70e_6 : Rule := ⟨.allocated, "市、县（市、区）人民政府规划和自然资源、城市管理、公安、交通运输、财政等行政主管部门", "做好与建筑工程施工扬尘污染防治管理有关的其他工作"⟩
theorem rule_d3f127b8f70e_6 (x : Record) :
    assess check_d3f127b8f70e_6 x = .missing ↔
      x.inScope check_d3f127b8f70e_6.office check_d3f127b8f70e_6.matter = .yes ∧
      allocation check_d3f127b8f70e_6 x = .yes ∧ x.performed check_d3f127b8f70e_6.office check_d3f127b8f70e_6.matter = .no :=
  missing_iff _ _
example : tests check_d3f127b8f70e_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《临汾市文物建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fc8e30c018fe15b95685328
原文节选
第十条（节选）　市、县（市、区）人民政府文物行政主管部门负责本行政区域内文物建筑的消防安全监督管理工作。
直接负责事项
-/
def check_ba257292c685_10 : Rule := ⟨.direct, "市、县（市、区）人民政府文物行政主管部门", "本行政区域内文物建筑的消防安全监督管理工作"⟩
theorem rule_ba257292c685_10 (x : Record) :
    assess check_ba257292c685_10 x = .missing ↔
      x.inScope check_ba257292c685_10.office check_ba257292c685_10.matter = .yes ∧
      allocation check_ba257292c685_10 x = .yes ∧ x.performed check_ba257292c685_10.office check_ba257292c685_10.matter = .no :=
  missing_iff _ _
example : tests check_ba257292c685_10 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《临汾市文物建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fc8e30c018fe15b95685328
原文节选
第三十八条（节选）　文物行政主管部门、消防救援机构应当按照各自职责，督促管理机构落实消防安全管理责任、采取消防安全措施、依法建立专职消防队或者志愿消防队。
职责分工事项
-/
def check_ba257292c685_38 : Rule := ⟨.allocated, "文物行政主管部门、消防救援机构", "督促管理机构落实消防安全管理责任、采取消防安全措施、依法建立专职消防队或者志愿消防队"⟩
theorem rule_ba257292c685_38 (x : Record) :
    assess check_ba257292c685_38 x = .missing ↔
      x.inScope check_ba257292c685_38.office check_ba257292c685_38.matter = .yes ∧
      allocation check_ba257292c685_38 x = .yes ∧ x.performed check_ba257292c685_38.office check_ba257292c685_38.matter = .no :=
  missing_iff _ _
example : tests check_ba257292c685_38 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《临汾市旅游资源保护和开发办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f4d1d72c4
原文节选
第五条（节选）　市、县（市、区）人民政府其他有关部门应当按照各自职责，做好旅游资源保护和开发的相关工作。
职责分工事项
-/
def check_02a3183be6c9_5 : Rule := ⟨.allocated, "市、县（市、区）人民政府其他有关部门", "做好旅游资源保护和开发的相关工作"⟩
theorem rule_02a3183be6c9_5 (x : Record) :
    assess check_02a3183be6c9_5 x = .missing ↔
      x.inScope check_02a3183be6c9_5.office check_02a3183be6c9_5.matter = .yes ∧
      allocation check_02a3183be6c9_5 x = .yes ∧ x.performed check_02a3183be6c9_5.office check_02a3183be6c9_5.matter = .no :=
  missing_iff _ _
example : tests check_02a3183be6c9_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《临汾市燃煤污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a123a0301c2951
原文节选
第五条（节选）　县级以上人民政府发展改革、工业和信息化、住房城乡建设、公安、能源、市场监督管理等主管部门在各自职责范围内对燃煤污染防治实施监督管理。
职责分工事项
-/
def check_80641606b31d_5 : Rule := ⟨.allocated, "县级以上人民政府发展改革、工业和信息化、住房城乡建设、公安、能源、市场监督管理等主管部门", "对燃煤污染防治实施监督管理"⟩
theorem rule_80641606b31d_5 (x : Record) :
    assess check_80641606b31d_5 x = .missing ↔
      x.inScope check_80641606b31d_5.office check_80641606b31d_5.matter = .yes ∧
      allocation check_80641606b31d_5 x = .yes ∧ x.performed check_80641606b31d_5.office check_80641606b31d_5.matter = .no :=
  missing_iff _ _
example : tests check_80641606b31d_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《临汾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12223054077f
原文节选
第四条（节选）　市、县（市、区）公安机关交通管理部门负责电动自行车的登记和道路通行管理。
直接负责事项
-/
def check_b2dfcd624314_4 : Rule := ⟨.direct, "市、县（市、区）公安机关交通管理部门", "电动自行车的登记和道路通行管理"⟩
theorem rule_b2dfcd624314_4 (x : Record) :
    assess check_b2dfcd624314_4 x = .missing ↔
      x.inScope check_b2dfcd624314_4.office check_b2dfcd624314_4.matter = .yes ∧
      allocation check_b2dfcd624314_4 x = .yes ∧ x.performed check_b2dfcd624314_4.office check_b2dfcd624314_4.matter = .no :=
  missing_iff _ _
example : tests check_b2dfcd624314_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《临汾市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860adbb58631d8
原文节选
第六条（节选）　市、县（市、区）人民政府文化和旅游、退役军人事务、发展和改革、财政、规划和自然资源、公安等部门按照各自职责做好红色文化资源保护传承的相关工作。
职责分工事项
-/
def check_91d93685b12e_6 : Rule := ⟨.allocated, "市、县（市、区）人民政府文化和旅游、退役军人事务、发展和改革、财政、规划和自然资源、公安等部门", "做好红色文化资源保护传承的相关工作"⟩
theorem rule_91d93685b12e_6 (x : Record) :
    assess check_91d93685b12e_6 x = .missing ↔
      x.inScope check_91d93685b12e_6.office check_91d93685b12e_6.matter = .yes ∧
      allocation check_91d93685b12e_6 x = .yes ∧ x.performed check_91d93685b12e_6.office check_91d93685b12e_6.matter = .no :=
  missing_iff _ _
example : tests check_91d93685b12e_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《临汾市非物质文化遗产保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d06e37032
原文节选
第六条（节选）　市、县（市、区）人民政府文化主管部门负责本行政区域内非物质文化遗产的保护、保存工作。
直接负责事项
-/
def check_b15b918371c3_6 : Rule := ⟨.direct, "市、县（市、区）人民政府文化主管部门", "本行政区域内非物质文化遗产的保护、保存工作"⟩
theorem rule_b15b918371c3_6 (x : Record) :
    assess check_b15b918371c3_6 x = .missing ↔
      x.inScope check_b15b918371c3_6.office check_b15b918371c3_6.matter = .yes ∧
      allocation check_b15b918371c3_6 x = .yes ∧ x.performed check_b15b918371c3_6.office check_b15b918371c3_6.matter = .no :=
  missing_iff _ _
example : tests check_b15b918371c3_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
