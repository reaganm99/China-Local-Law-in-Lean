import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《舟山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b751ee2364a
原文节选
第三条（节选）　住房城乡建设行政主管部门负责城市绿化的建设管理工作。
直接负责事项
-/
def check_c4dc3e24eb88_3 : Rule := ⟨.direct, "住房城乡建设行政主管部门", "城市绿化的建设管理工作"⟩
theorem rule_c4dc3e24eb88_3 (x : Record) :
    assess check_c4dc3e24eb88_3 x = .missing ↔
      x.inScope check_c4dc3e24eb88_3.office check_c4dc3e24eb88_3.matter = .yes ∧
      allocation check_c4dc3e24eb88_3 x = .yes ∧ x.performed check_c4dc3e24eb88_3.office check_c4dc3e24eb88_3.matter = .no :=
  missing_iff _ _
example : tests check_c4dc3e24eb88_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《舟山市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce16afc23094
原文节选
第五条（节选）　交通运输主管部门负责出租汽车行业的规划编制、行政许可、监督检查等管理工作。
直接负责事项
-/
def check_f6201bbfb285_5 : Rule := ⟨.direct, "交通运输主管部门", "出租汽车行业的规划编制、行政许可、监督检查等管理工作"⟩
theorem rule_f6201bbfb285_5 (x : Record) :
    assess check_f6201bbfb285_5 x = .missing ↔
      x.inScope check_f6201bbfb285_5.office check_f6201bbfb285_5.matter = .yes ∧
      allocation check_f6201bbfb285_5 x = .yes ∧ x.performed check_f6201bbfb285_5.office check_f6201bbfb285_5.matter = .no :=
  missing_iff _ _
example : tests check_f6201bbfb285_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《舟山市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe0b42be7f0c
原文节选
第四十一条（节选）　卫生健康、医疗保障等部门应当按照各自职责,完善基本医疗保险用药管理、用药报销政策,保障基层医疗卫生机构药品配备,为老年人治疗常见病、慢性病用药、家庭病床配药以及医疗费用结算提供方便。
职责分工事项
-/
def check_85b183fcd6e9_41 : Rule := ⟨.allocated, "卫生健康、医疗保障等部门", ",完善基本医疗保险用药管理、用药报销政策,保障基层医疗卫生机构药品配备,为老年人治疗常见病、慢性病用药、家庭病床配药以及医疗费用结算提供方便"⟩
theorem rule_85b183fcd6e9_41 (x : Record) :
    assess check_85b183fcd6e9_41 x = .missing ↔
      x.inScope check_85b183fcd6e9_41.office check_85b183fcd6e9_41.matter = .yes ∧
      allocation check_85b183fcd6e9_41 x = .yes ∧ x.performed check_85b183fcd6e9_41.office check_85b183fcd6e9_41.matter = .no :=
  missing_iff _ _
example : tests check_85b183fcd6e9_41 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《舟山市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683c0fef040943
原文节选
第四条（节选）　城市管理行政主管部门负责户外广告和招牌设置的监督管理工作。
直接负责事项
-/
def check_ac2e5769b9c7_4 : Rule := ⟨.direct, "城市管理行政主管部门", "户外广告和招牌设置的监督管理工作"⟩
theorem rule_ac2e5769b9c7_4 (x : Record) :
    assess check_ac2e5769b9c7_4 x = .missing ↔
      x.inScope check_ac2e5769b9c7_4.office check_ac2e5769b9c7_4.matter = .yes ∧
      allocation check_ac2e5769b9c7_4 x = .yes ∧ x.performed check_ac2e5769b9c7_4.office check_ac2e5769b9c7_4.matter = .no :=
  missing_iff _ _
example : tests check_ac2e5769b9c7_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《舟山市港口船舶污染物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b7d8319369c
原文节选
第七条（节选）　海事管理机构负责所辖港区水域内船舶和港区水域外非渔业船舶污染海洋环境的监督管理。
直接负责事项
-/
def check_490b523c692c_7 : Rule := ⟨.direct, "海事管理机构", "所辖港区水域内船舶和港区水域外非渔业船舶污染海洋环境的监督管理"⟩
theorem rule_490b523c692c_7 (x : Record) :
    assess check_490b523c692c_7 x = .missing ↔
      x.inScope check_490b523c692c_7.office check_490b523c692c_7.matter = .yes ∧
      allocation check_490b523c692c_7 x = .yes ∧ x.performed check_490b523c692c_7.office check_490b523c692c_7.matter = .no :=
  missing_iff _ _
example : tests check_490b523c692c_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文节选
第五条（节选）　发展改革、公安、司法行政、自然资源与规划、生态环境、市场监管、综合执法、人防、消防等行政管理部门按照各自职责，做好物业管理的监督管理工作。
职责分工事项
-/
def check_74c4a0b62f43_5 : Rule := ⟨.allocated, "发展改革、公安、司法行政、自然资源与规划、生态环境、市场监管、综合执法、人防、消防等行政管理部门", "做好物业管理的监督管理工作"⟩
theorem rule_74c4a0b62f43_5 (x : Record) :
    assess check_74c4a0b62f43_5 x = .missing ↔
      x.inScope check_74c4a0b62f43_5.office check_74c4a0b62f43_5.matter = .yes ∧
      allocation check_74c4a0b62f43_5 x = .yes ∧ x.performed check_74c4a0b62f43_5.office check_74c4a0b62f43_5.matter = .no :=
  missing_iff _ _
example : tests check_74c4a0b62f43_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《舟山市瓶装燃气运输与配送管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e0cb4e35bfc
原文节选
第五条（节选）　道路运输主管部门负责瓶装燃气道路运输企业及运输车辆的监督管理。
直接负责事项
-/
def check_d280b65c46e7_5 : Rule := ⟨.direct, "道路运输主管部门", "瓶装燃气道路运输企业及运输车辆的监督管理"⟩
theorem rule_d280b65c46e7_5 (x : Record) :
    assess check_d280b65c46e7_5 x = .missing ↔
      x.inScope check_d280b65c46e7_5.office check_d280b65c46e7_5.matter = .yes ∧
      allocation check_d280b65c46e7_5 x = .yes ∧ x.performed check_d280b65c46e7_5.office check_d280b65c46e7_5.matter = .no :=
  missing_iff _ _
example : tests check_d280b65c46e7_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《舟山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cd1e3e6336a
原文节选
第五条（节选）　市场监督管理部门负责本行政区域内电梯安全监督管理工作。
直接负责事项
-/
def check_c08b5b96b71b_5 : Rule := ⟨.direct, "市场监督管理部门", "本行政区域内电梯安全监督管理工作"⟩
theorem rule_c08b5b96b71b_5 (x : Record) :
    assess check_c08b5b96b71b_5 x = .missing ↔
      x.inScope check_c08b5b96b71b_5.office check_c08b5b96b71b_5.matter = .yes ∧
      allocation check_c08b5b96b71b_5 x = .yes ∧ x.performed check_c08b5b96b71b_5.office check_c08b5b96b71b_5.matter = .no :=
  missing_iff _ _
example : tests check_c08b5b96b71b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《舟山市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c77600aa6619
原文节选
第五条（节选）　市、县（区）科技行政主管部门负责本行政区域内科技创新促进工作的统筹协调、指导和监督管理。
直接负责事项
-/
def check_f721f1f9ba54_5 : Rule := ⟨.direct, "市、县（区）科技行政主管部门", "本行政区域内科技创新促进工作的统筹协调、指导和监督管理"⟩
theorem rule_f721f1f9ba54_5 (x : Record) :
    assess check_f721f1f9ba54_5 x = .missing ↔
      x.inScope check_f721f1f9ba54_5.office check_f721f1f9ba54_5.matter = .yes ∧
      allocation check_f721f1f9ba54_5 x = .yes ∧ x.performed check_f721f1f9ba54_5.office check_f721f1f9ba54_5.matter = .no :=
  missing_iff _ _
example : tests check_f721f1f9ba54_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《舟山市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e577d9f15599
原文节选
第五条（节选）　网格化工作机构负责研究和制定网格化服务管理政策和制度,承担组织协调、指挥调度、联动处置、跟踪反馈、监督检查、绩效考评、宣传引导等工作。
直接负责事项
-/
def check_17ccaf099dbb_5 : Rule := ⟨.direct, "网格化工作机构", "研究和制定网格化服务管理政策和制度,承担组织协调、指挥调度、联动处置、跟踪反馈、监督检查、绩效考评、宣传引导等工作"⟩
theorem rule_17ccaf099dbb_5 (x : Record) :
    assess check_17ccaf099dbb_5 x = .missing ↔
      x.inScope check_17ccaf099dbb_5.office check_17ccaf099dbb_5.matter = .yes ∧
      allocation check_17ccaf099dbb_5 x = .yes ∧ x.performed check_17ccaf099dbb_5.office check_17ccaf099dbb_5.matter = .no :=
  missing_iff _ _
example : tests check_17ccaf099dbb_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《舟山市陆源污水间接排放海洋管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7dd9271340
原文节选
第四条（节选）　城市管理部门负责对城镇污水集中处理设施运行、维护等活动的监督管理。
直接负责事项
-/
def check_46095584ded9_4 : Rule := ⟨.direct, "城市管理部门", "对城镇污水集中处理设施运行、维护等活动的监督管理"⟩
theorem rule_46095584ded9_4 (x : Record) :
    assess check_46095584ded9_4 x = .missing ↔
      x.inScope check_46095584ded9_4.office check_46095584ded9_4.matter = .yes ∧
      allocation check_46095584ded9_4 x = .yes ∧ x.performed check_46095584ded9_4.office check_46095584ded9_4.matter = .no :=
  missing_iff _ _
example : tests check_46095584ded9_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
