import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《邵阳市乡村公路管理养护规定》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018aac96204a334c
原文节选
第四条（节选）　村（居）民委员会负责组织本村（社区）村道及作为村道管理的乡村公路的管理和养护。
直接负责事项
-/
def check_193bcf9ccfb6_4 : Rule := ⟨.direct, "村（居）民委员会", "组织本村（社区）村道及作为村道管理的乡村公路的管理和养护"⟩
theorem rule_193bcf9ccfb6_4 (x : Record) :
    assess check_193bcf9ccfb6_4 x = .missing ↔
      x.inScope check_193bcf9ccfb6_4.office check_193bcf9ccfb6_4.matter = .yes ∧
      allocation check_193bcf9ccfb6_4 x = .yes ∧ x.performed check_193bcf9ccfb6_4.office check_193bcf9ccfb6_4.matter = .no :=
  missing_iff _ _
example : tests check_193bcf9ccfb6_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《邵阳市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed7d29bf7783
原文节选
第四条（节选）　县级以上人民政府农业农村主管部门负责乡村清洁工作的统筹协调、督促指导和监督管理等工作。
直接负责事项
-/
def check_c0b764f00d2f_4 : Rule := ⟨.direct, "县级以上人民政府农业农村主管部门", "乡村清洁工作的统筹协调、督促指导和监督管理等工作"⟩
theorem rule_c0b764f00d2f_4 (x : Record) :
    assess check_c0b764f00d2f_4 x = .missing ↔
      x.inScope check_c0b764f00d2f_4.office check_c0b764f00d2f_4.matter = .yes ∧
      allocation check_c0b764f00d2f_4 x = .yes ∧ x.performed check_c0b764f00d2f_4.office check_c0b764f00d2f_4.matter = .no :=
  missing_iff _ _
example : tests check_c0b764f00d2f_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《邵阳市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed7d29bf7783
原文节选
第六条（节选）　村（居）民委员会负责本区域内村道、广场、沟渠和溪流等公共区域的清洁。
直接负责事项
-/
def check_c0b764f00d2f_6 : Rule := ⟨.direct, "村（居）民委员会", "本区域内村道、广场、沟渠和溪流等公共区域的清洁"⟩
theorem rule_c0b764f00d2f_6 (x : Record) :
    assess check_c0b764f00d2f_6 x = .missing ↔
      x.inScope check_c0b764f00d2f_6.office check_c0b764f00d2f_6.matter = .yes ∧
      allocation check_c0b764f00d2f_6 x = .yes ∧ x.performed check_c0b764f00d2f_6.office check_c0b764f00d2f_6.matter = .no :=
  missing_iff _ _
example : tests check_c0b764f00d2f_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《邵阳市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7af1577920
原文节选
第三条（节选）　城市管理部门负责城市公园、广场的监督管理；
直接负责事项
-/
def check_fce4dcc2ca80_3 : Rule := ⟨.direct, "城市管理部门", "城市公园、广场的监督管理"⟩
theorem rule_fce4dcc2ca80_3 (x : Record) :
    assess check_fce4dcc2ca80_3 x = .missing ↔
      x.inScope check_fce4dcc2ca80_3.office check_fce4dcc2ca80_3.matter = .yes ∧
      allocation check_fce4dcc2ca80_3 x = .yes ∧ x.performed check_fce4dcc2ca80_3.office check_fce4dcc2ca80_3.matter = .no :=
  missing_iff _ _
example : tests check_fce4dcc2ca80_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《邵阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685ac60cbd0f32
原文节选
第五条（节选）　城市管理部门负责城市绿化的监督管理及其综合执法工作。
直接负责事项
-/
def check_20e99a3c1324_5 : Rule := ⟨.direct, "城市管理部门", "城市绿化的监督管理及其综合执法工作"⟩
theorem rule_20e99a3c1324_5 (x : Record) :
    assess check_20e99a3c1324_5 x = .missing ↔
      x.inScope check_20e99a3c1324_5.office check_20e99a3c1324_5.matter = .yes ∧
      allocation check_20e99a3c1324_5 x = .yes ∧ x.performed check_20e99a3c1324_5.office check_20e99a3c1324_5.matter = .no :=
  missing_iff _ _
example : tests check_20e99a3c1324_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《邵阳市大气颗粒物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7c4652792f
原文节选
第四条（节选）　生态环境主管部门负责本行政区域大气颗粒物污染防治工作的统一监督管理。
直接负责事项
-/
def check_a75f9036b285_4 : Rule := ⟨.direct, "生态环境主管部门", "本行政区域大气颗粒物污染防治工作的统一监督管理"⟩
theorem rule_a75f9036b285_4 (x : Record) :
    assess check_a75f9036b285_4 x = .missing ↔
      x.inScope check_a75f9036b285_4.office check_a75f9036b285_4.matter = .yes ∧
      allocation check_a75f9036b285_4 x = .yes ∧ x.performed check_a75f9036b285_4.office check_a75f9036b285_4.matter = .no :=
  missing_iff _ _
example : tests check_a75f9036b285_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《邵阳市大气颗粒物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7c4652792f
原文节选
第二十一条（节选）　海事管理机构、渔业渔政主管部门应当在各自职责范围内对船舶的大气污染物排放状况、排放控制系统运行情况进行监督检查；
职责分工事项
-/
def check_a75f9036b285_21 : Rule := ⟨.allocated, "海事管理机构、渔业渔政主管部门", "对船舶的大气污染物排放状况、排放控制系统运行情况进行监督检查"⟩
theorem rule_a75f9036b285_21 (x : Record) :
    assess check_a75f9036b285_21 x = .missing ↔
      x.inScope check_a75f9036b285_21.office check_a75f9036b285_21.matter = .yes ∧
      allocation check_a75f9036b285_21 x = .yes ∧ x.performed check_a75f9036b285_21.office check_a75f9036b285_21.matter = .no :=
  missing_iff _ _
example : tests check_a75f9036b285_21 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《邵阳市小广告发布管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018aac9a45243732
原文节选
第三条（节选）　市场监督管理、教育、工业和信息化、公安、司法、财政、住房和城乡建设、文旅广体、卫生健康等有关部门按照各自职责做好小广告发布监督管理工作。
职责分工事项
-/
def check_e0c8da5680cb_3 : Rule := ⟨.allocated, "市场监督管理、教育、工业和信息化、公安、司法、财政、住房和城乡建设、文旅广体、卫生健康等有关部门", "做好小广告发布监督管理工作"⟩
theorem rule_e0c8da5680cb_3 (x : Record) :
    assess check_e0c8da5680cb_3 x = .missing ↔
      x.inScope check_e0c8da5680cb_3.office check_e0c8da5680cb_3.matter = .yes ∧
      allocation check_e0c8da5680cb_3 x = .yes ∧ x.performed check_e0c8da5680cb_3.office check_e0c8da5680cb_3.matter = .no :=
  missing_iff _ _
example : tests check_e0c8da5680cb_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《邵阳市崀山脐橙产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193249a62c238fe
原文节选
第二条（节选）　市、新宁县人民政府农业农村主管部门负责崀山脐橙产业发展的统筹协调、技术服务、监督管理等工作。
直接负责事项
-/
def check_225c2b875bbf_2 : Rule := ⟨.direct, "市、新宁县人民政府农业农村主管部门", "崀山脐橙产业发展的统筹协调、技术服务、监督管理等工作"⟩
theorem rule_225c2b875bbf_2 (x : Record) :
    assess check_225c2b875bbf_2 x = .missing ↔
      x.inScope check_225c2b875bbf_2.office check_225c2b875bbf_2.matter = .yes ∧
      allocation check_225c2b875bbf_2 x = .yes ∧ x.performed check_225c2b875bbf_2.office check_225c2b875bbf_2.matter = .no :=
  missing_iff _ _
example : tests check_225c2b875bbf_2 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《邵阳市村庄规划和村民建房管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9b88784054e
原文节选
第五条（节选）　市、县（市、区）人民政府农业农村主管部门负责农村宅基地监督管理和服务工作。
直接负责事项
-/
def check_d61771679628_5 : Rule := ⟨.direct, "市、县（市、区）人民政府农业农村主管部门", "农村宅基地监督管理和服务工作"⟩
theorem rule_d61771679628_5 (x : Record) :
    assess check_d61771679628_5 x = .missing ↔
      x.inScope check_d61771679628_5.office check_d61771679628_5.matter = .yes ∧
      allocation check_d61771679628_5 x = .yes ∧ x.performed check_d61771679628_5.office check_d61771679628_5.matter = .no :=
  missing_iff _ _
example : tests check_d61771679628_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
