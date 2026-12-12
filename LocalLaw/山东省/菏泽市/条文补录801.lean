import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《菏泽市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf7c03692f5c
原文节选
第五条（节选）　自然资源和规划主管部门负责地下管线的规划管理等相关工作。
直接负责事项
-/
def check_8097b877f607_5 : Rule := ⟨.direct, "自然资源和规划主管部门", "地下管线的规划管理等相关工作"⟩
theorem rule_8097b877f607_5 (x : Record) :
    assess check_8097b877f607_5 x = .missing ↔
      x.inScope check_8097b877f607_5.office check_8097b877f607_5.matter = .yes ∧
      allocation check_8097b877f607_5 x = .yes ∧ x.performed check_8097b877f607_5.office check_8097b877f607_5.matter = .no :=
  missing_iff _ _
example : tests check_8097b877f607_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《菏泽市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e
原文节选
第四条（节选）　市、县人民政府负责组织领导本行政区域内的城乡规划工作。
直接负责事项
-/
def check_9565b474d907_4 : Rule := ⟨.direct, "市、县人民政府", "组织领导本行政区域内的城乡规划工作"⟩
theorem rule_9565b474d907_4 (x : Record) :
    assess check_9565b474d907_4 x = .missing ↔
      x.inScope check_9565b474d907_4.office check_9565b474d907_4.matter = .yes ∧
      allocation check_9565b474d907_4 x = .yes ∧ x.performed check_9565b474d907_4.office check_9565b474d907_4.matter = .no :=
  missing_iff _ _
example : tests check_9565b474d907_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《菏泽市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a5a21c591a
原文节选
第五条（节选）　市城市绿化行政主管部门负责全市城市绿化工作。
直接负责事项
-/
def check_599dd72c644a_5 : Rule := ⟨.direct, "市城市绿化行政主管部门", "全市城市绿化工作"⟩
theorem rule_599dd72c644a_5 (x : Record) :
    assess check_599dd72c644a_5 x = .missing ↔
      x.inScope check_599dd72c644a_5.office check_599dd72c644a_5.matter = .yes ∧
      allocation check_599dd72c644a_5 x = .yes ∧ x.performed check_599dd72c644a_5.office check_599dd72c644a_5.matter = .no :=
  missing_iff _ _
example : tests check_599dd72c644a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《菏泽市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246a22446b60
原文节选
第四条（节选）　市城市管理行政主管部门负责全市城镇容貌和环境卫生管理工作。
直接负责事项
-/
def check_8a8b041c14cb_4 : Rule := ⟨.direct, "市城市管理行政主管部门", "全市城镇容貌和环境卫生管理工作"⟩
theorem rule_8a8b041c14cb_4 (x : Record) :
    assess check_8a8b041c14cb_4 x = .missing ↔
      x.inScope check_8a8b041c14cb_4.office check_8a8b041c14cb_4.matter = .yes ∧
      allocation check_8a8b041c14cb_4 x = .yes ∧ x.performed check_8a8b041c14cb_4.office check_8a8b041c14cb_4.matter = .no :=
  missing_iff _ _
example : tests check_8a8b041c14cb_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《菏泽市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246bf2106b69
原文节选
第五条（节选）　其他相关部门应当在各自职责范围内做好水污染防治相关工作。
职责分工事项
-/
def check_0556c9396557_5 : Rule := ⟨.allocated, "其他相关部门", "做好水污染防治相关工作"⟩
theorem rule_0556c9396557_5 (x : Record) :
    assess check_0556c9396557_5 x = .missing ↔
      x.inScope check_0556c9396557_5.office check_0556c9396557_5.matter = .yes ∧
      allocation check_0556c9396557_5 x = .yes ∧ x.performed check_0556c9396557_5.office check_0556c9396557_5.matter = .no :=
  missing_iff _ _
example : tests check_0556c9396557_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《菏泽市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e103cfd22079d
原文节选
第四条（节选）　应急管理、消防救援、生态环境、住房和城乡建设、城市管理等部门应当按照各自职责做好烟花爆竹燃放管理相关工作。
职责分工事项
-/
def check_2939248d8d4e_4 : Rule := ⟨.allocated, "应急管理、消防救援、生态环境、住房和城乡建设、城市管理等部门", "做好烟花爆竹燃放管理相关工作"⟩
theorem rule_2939248d8d4e_4 (x : Record) :
    assess check_2939248d8d4e_4 x = .missing ↔
      x.inScope check_2939248d8d4e_4.office check_2939248d8d4e_4.matter = .yes ∧
      allocation check_2939248d8d4e_4 x = .yes ∧ x.performed check_2939248d8d4e_4.office check_2939248d8d4e_4.matter = .no :=
  missing_iff _ _
example : tests check_2939248d8d4e_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《菏泽市牡丹产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a105354d82f3c
原文节选
第五条（节选）　市场监督管理部门负责牡丹产品质量监管、品牌建设、标准化建设、知识产权保护等工作。
直接负责事项
-/
def check_9b63ffe859fa_5 : Rule := ⟨.direct, "市场监督管理部门", "牡丹产品质量监管、品牌建设、标准化建设、知识产权保护等工作"⟩
theorem rule_9b63ffe859fa_5 (x : Record) :
    assess check_9b63ffe859fa_5 x = .missing ↔
      x.inScope check_9b63ffe859fa_5.office check_9b63ffe859fa_5.matter = .yes ∧
      allocation check_9b63ffe859fa_5 x = .yes ∧ x.performed check_9b63ffe859fa_5.office check_9b63ffe859fa_5.matter = .no :=
  missing_iff _ _
example : tests check_9b63ffe859fa_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《菏泽市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b0cb071cb6
原文节选
第四条（节选）　市人民政府住房城乡建设主管部门负责全市物业管理活动的政策指导、行业发展规划和监督管理工作。
直接负责事项
-/
def check_1eda1e2d04f7_4 : Rule := ⟨.direct, "市人民政府住房城乡建设主管部门", "全市物业管理活动的政策指导、行业发展规划和监督管理工作"⟩
theorem rule_1eda1e2d04f7_4 (x : Record) :
    assess check_1eda1e2d04f7_4 x = .missing ↔
      x.inScope check_1eda1e2d04f7_4.office check_1eda1e2d04f7_4.matter = .yes ∧
      allocation check_1eda1e2d04f7_4 x = .yes ∧ x.performed check_1eda1e2d04f7_4.office check_1eda1e2d04f7_4.matter = .no :=
  missing_iff _ _
example : tests check_1eda1e2d04f7_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《菏泽市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301757887f5734a6f
原文节选
第五条（节选）　城市管理行政主管部门负责辖区内餐厨废弃物监督管理工作。
直接负责事项
-/
def check_e7f621587c86_5 : Rule := ⟨.direct, "城市管理行政主管部门", "辖区内餐厨废弃物监督管理工作"⟩
theorem rule_e7f621587c86_5 (x : Record) :
    assess check_e7f621587c86_5 x = .missing ↔
      x.inScope check_e7f621587c86_5.office check_e7f621587c86_5.matter = .yes ∧
      allocation check_e7f621587c86_5 x = .yes ∧ x.performed check_e7f621587c86_5.office check_e7f621587c86_5.matter = .no :=
  missing_iff _ _
example : tests check_e7f621587c86_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
