import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《阳泉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804607417534bf
原文节选
第五条（节选）　市城市绿化行政主管部门负责规划区内城市绿化的检查、指导和监督工作。
直接负责事项
-/
def check_6b9dbf899700_5 : Rule := ⟨.direct, "市城市绿化行政主管部门", "规划区内城市绿化的检查、指导和监督工作"⟩
theorem rule_6b9dbf899700_5 (x : Record) :
    assess check_6b9dbf899700_5 x = .missing ↔
      x.inScope check_6b9dbf899700_5.office check_6b9dbf899700_5.matter = .yes ∧
      allocation check_6b9dbf899700_5 x = .yes ∧ x.performed check_6b9dbf899700_5.office check_6b9dbf899700_5.matter = .no :=
  missing_iff _ _
example : tests check_6b9dbf899700_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《阳泉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804607417534bf
原文节选
第四十条（节选）　城市绿化行政主管部门负责监督和技术指导。
直接负责事项
-/
def check_6b9dbf899700_40 : Rule := ⟨.direct, "城市绿化行政主管部门", "监督和技术指导"⟩
theorem rule_6b9dbf899700_40 (x : Record) :
    assess check_6b9dbf899700_40 x = .missing ↔
      x.inScope check_6b9dbf899700_40.office check_6b9dbf899700_40.matter = .yes ∧
      allocation check_6b9dbf899700_40 x = .yes ∧ x.performed check_6b9dbf899700_40.office check_6b9dbf899700_40.matter = .no :=
  missing_iff _ _
example : tests check_6b9dbf899700_40 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《阳泉市智能网联汽车管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce7f027466b2
原文节选
第四条（节选）　市工业和信息化主管部门负责智能网联汽车产品管理等工作。
直接负责事项
-/
def check_682d85304e29_4 : Rule := ⟨.direct, "市工业和信息化主管部门", "智能网联汽车产品管理等工作"⟩
theorem rule_682d85304e29_4 (x : Record) :
    assess check_682d85304e29_4 x = .missing ↔
      x.inScope check_682d85304e29_4.office check_682d85304e29_4.matter = .yes ∧
      allocation check_682d85304e29_4 x = .yes ∧ x.performed check_682d85304e29_4.office check_682d85304e29_4.matter = .no :=
  missing_iff _ _
example : tests check_682d85304e29_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《阳泉市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451a86dc00f2c
原文节选
第二十二条（节选）　卫生健康、教育、交通运输、工业和信息化、公安、市场监督管理、文化和旅游、体育、烟草专卖等行政主管部门应当按照各自职责，监督管理医疗卫生机构、学校、公共交通工具、互联网服务场所、旅馆、餐饮服务经营场所以及文化、娱乐、公共体育场所的控制吸烟工作。
职责分工事项
-/
def check_3ae52e018cc5_22 : Rule := ⟨.allocated, "卫生健康、教育、交通运输、工业和信息化、公安、市场监督管理、文化和旅游、体育、烟草专卖等行政主管部门", "监督管理医疗卫生机构、学校、公共交通工具、互联网服务场所、旅馆、餐饮服务经营场所以及文化、娱乐、公共体育场所的控制吸烟工作"⟩
theorem rule_3ae52e018cc5_22 (x : Record) :
    assess check_3ae52e018cc5_22 x = .missing ↔
      x.inScope check_3ae52e018cc5_22.office check_3ae52e018cc5_22.matter = .yes ∧
      allocation check_3ae52e018cc5_22 x = .yes ∧ x.performed check_3ae52e018cc5_22.office check_3ae52e018cc5_22.matter = .no :=
  missing_iff _ _
example : tests check_3ae52e018cc5_22 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《阳泉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6
原文节选
第五条（节选）　市、县（区）人民政府住房和城乡建设主管部门负责本行政区域内物业管理活动的指导和监督管理工作。
直接负责事项
-/
def check_464a96bedbd1_5 : Rule := ⟨.direct, "市、县（区）人民政府住房和城乡建设主管部门", "本行政区域内物业管理活动的指导和监督管理工作"⟩
theorem rule_464a96bedbd1_5 (x : Record) :
    assess check_464a96bedbd1_5 x = .missing ↔
      x.inScope check_464a96bedbd1_5.office check_464a96bedbd1_5.matter = .yes ∧
      allocation check_464a96bedbd1_5 x = .yes ∧ x.performed check_464a96bedbd1_5.office check_464a96bedbd1_5.matter = .no :=
  missing_iff _ _
example : tests check_464a96bedbd1_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《阳泉市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93ed62a77176
原文节选
第六条（节选）　市、县（区）公安机关交通管理部门负责本行政区域内电动自行车登记和道路通行管理。
直接负责事项
-/
def check_6d4f4192b9b5_6 : Rule := ⟨.direct, "市、县（区）公安机关交通管理部门", "本行政区域内电动自行车登记和道路通行管理"⟩
theorem rule_6d4f4192b9b5_6 (x : Record) :
    assess check_6d4f4192b9b5_6 x = .missing ↔
      x.inScope check_6d4f4192b9b5_6.office check_6d4f4192b9b5_6.matter = .yes ∧
      allocation check_6d4f4192b9b5_6 x = .yes ∧ x.performed check_6d4f4192b9b5_6.office check_6d4f4192b9b5_6.matter = .no :=
  missing_iff _ _
example : tests check_6d4f4192b9b5_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《阳泉市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163eda6dafb6dd5
原文节选
第五条（节选）　市、县（区）人民政府公安机关交通管理部门负责本行政区域内的道路交通安全管理工作。
直接负责事项
-/
def check_aaa2613985c0_5 : Rule := ⟨.direct, "市、县（区）人民政府公安机关交通管理部门", "本行政区域内的道路交通安全管理工作"⟩
theorem rule_aaa2613985c0_5 (x : Record) :
    assess check_aaa2613985c0_5 x = .missing ↔
      x.inScope check_aaa2613985c0_5.office check_aaa2613985c0_5.matter = .yes ∧
      allocation check_aaa2613985c0_5 x = .yes ∧ x.performed check_aaa2613985c0_5.office check_aaa2613985c0_5.matter = .no :=
  missing_iff _ _
example : tests check_aaa2613985c0_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《阳泉市野外用火管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cbbdf0a152da4
原文节选
第三条（节选）　能源主管部门负责穿越森林、草原、林地及其边缘的输电线路、油气输送管道、新能源发电等防火责任单位的安全监督管理。
直接负责事项
-/
def check_f817f495db3f_3 : Rule := ⟨.direct, "能源主管部门", "穿越森林、草原、林地及其边缘的输电线路、油气输送管道、新能源发电等防火责任单位的安全监督管理"⟩
theorem rule_f817f495db3f_3 (x : Record) :
    assess check_f817f495db3f_3 x = .missing ↔
      x.inScope check_f817f495db3f_3.office check_f817f495db3f_3.matter = .yes ∧
      allocation check_f817f495db3f_3 x = .yes ∧ x.performed check_f817f495db3f_3.office check_f817f495db3f_3.matter = .no :=
  missing_iff _ _
example : tests check_f817f495db3f_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
