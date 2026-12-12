import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《歙县徽州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9196117fb
原文节选
第四条（节选）　歙县人民政府负责徽州古城保护、管理和利用工作。
直接负责事项
-/
def check_e00c3f7fa86a_4 : Rule := ⟨.direct, "歙县人民政府", "徽州古城保护、管理和利用工作"⟩
theorem rule_e00c3f7fa86a_4 (x : Record) :
    assess check_e00c3f7fa86a_4 x = .missing ↔
      x.inScope check_e00c3f7fa86a_4.office check_e00c3f7fa86a_4.matter = .yes ∧
      allocation check_e00c3f7fa86a_4 x = .yes ∧ x.performed check_e00c3f7fa86a_4.office check_e00c3f7fa86a_4.matter = .no :=
  missing_iff _ _
example : tests check_e00c3f7fa86a_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黄山市传统名茶保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d7d6dec5d3f
原文节选
第五条（节选）　市、县（区）农业农村管理部门负责辖区内黄山传统名茶保护和管理工作。
直接负责事项
-/
def check_804c3d8efeb6_5 : Rule := ⟨.direct, "市、县（区）农业农村管理部门", "辖区内黄山传统名茶保护和管理工作"⟩
theorem rule_804c3d8efeb6_5 (x : Record) :
    assess check_804c3d8efeb6_5 x = .missing ↔
      x.inScope check_804c3d8efeb6_5.office check_804c3d8efeb6_5.matter = .yes ∧
      allocation check_804c3d8efeb6_5 x = .yes ∧ x.performed check_804c3d8efeb6_5.office check_804c3d8efeb6_5.matter = .no :=
  missing_iff _ _
example : tests check_804c3d8efeb6_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黄山市农药安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a6d07235dbb
原文节选
第五条（节选）　市、县（区）人民政府农业行政主管部门负责本行政区域内的农药安全监督管理工作。
直接负责事项
-/
def check_d8cbff785e51_5 : Rule := ⟨.direct, "市、县（区）人民政府农业行政主管部门", "本行政区域内的农药安全监督管理工作"⟩
theorem rule_d8cbff785e51_5 (x : Record) :
    assess check_d8cbff785e51_5 x = .missing ↔
      x.inScope check_d8cbff785e51_5.office check_d8cbff785e51_5.matter = .yes ∧
      allocation check_d8cbff785e51_5 x = .yes ∧ x.performed check_d8cbff785e51_5.office check_d8cbff785e51_5.matter = .no :=
  missing_iff _ _
example : tests check_d8cbff785e51_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黄山市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a6c185b5db5
原文节选
第五条（节选）　市、县（区）人民政府商务主管部门负责本行政区域内制止餐饮浪费行为的行业管理工作。
直接负责事项
-/
def check_68630ddc37b0_5 : Rule := ⟨.direct, "市、县（区）人民政府商务主管部门", "本行政区域内制止餐饮浪费行为的行业管理工作"⟩
theorem rule_68630ddc37b0_5 (x : Record) :
    assess check_68630ddc37b0_5 x = .missing ↔
      x.inScope check_68630ddc37b0_5.office check_68630ddc37b0_5.matter = .yes ∧
      allocation check_68630ddc37b0_5 x = .yes ∧ x.performed check_68630ddc37b0_5.office check_68630ddc37b0_5.matter = .no :=
  missing_iff _ _
example : tests check_68630ddc37b0_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黄山市实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560e91151727d
原文节选
第四条（节选）　市、县（区）人民政府文化和旅游主管部门负责本行政区域内非物质文化遗产保护、保存工作。
直接负责事项
-/
def check_d51081f77de1_4 : Rule := ⟨.direct, "市、县（区）人民政府文化和旅游主管部门", "本行政区域内非物质文化遗产保护、保存工作"⟩
theorem rule_d51081f77de1_4 (x : Record) :
    assess check_d51081f77de1_4 x = .missing ↔
      x.inScope check_d51081f77de1_4.office check_d51081f77de1_4.matter = .yes ∧
      allocation check_d51081f77de1_4 x = .yes ∧ x.performed check_d51081f77de1_4.office check_d51081f77de1_4.matter = .no :=
  missing_iff _ _
example : tests check_d51081f77de1_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黄山市屯溪老街历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197522b9e103b68
原文节选
第四条（节选）　屯溪老街管理委员会负责屯溪老街日常保护、管理和利用工作。
直接负责事项
-/
def check_0a4f9a15755d_4 : Rule := ⟨.direct, "屯溪老街管理委员会", "屯溪老街日常保护、管理和利用工作"⟩
theorem rule_0a4f9a15755d_4 (x : Record) :
    assess check_0a4f9a15755d_4 x = .missing ↔
      x.inScope check_0a4f9a15755d_4.office check_0a4f9a15755d_4.matter = .yes ∧
      allocation check_0a4f9a15755d_4 x = .yes ∧ x.performed check_0a4f9a15755d_4.office check_0a4f9a15755d_4.matter = .no :=
  missing_iff _ _
example : tests check_0a4f9a15755d_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黄山市徽州古建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb613c838d0161462eff8f0031
原文节选
第五条（节选）　市、县（区）人民政府文物主管部门负责本行政区域内古建筑保护利用的监督管理。
直接负责事项
-/
def check_3fbcb742542d_5 : Rule := ⟨.direct, "市、县（区）人民政府文物主管部门", "本行政区域内古建筑保护利用的监督管理"⟩
theorem rule_3fbcb742542d_5 (x : Record) :
    assess check_3fbcb742542d_5 x = .missing ↔
      x.inScope check_3fbcb742542d_5.office check_3fbcb742542d_5.matter = .yes ∧
      allocation check_3fbcb742542d_5 x = .yes ∧ x.performed check_3fbcb742542d_5.office check_3fbcb742542d_5.matter = .no :=
  missing_iff _ _
example : tests check_3fbcb742542d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《黄山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce0398f47d6
原文节选
第二十四条（节选）　公安机关、城市管理部门应当按照各自职责合理设置机动车和非机动车停放地点。
职责分工事项
-/
def check_96bf4bd3dc1d_24 : Rule := ⟨.allocated, "公安机关、城市管理部门", "合理设置机动车和非机动车停放地点"⟩
theorem rule_96bf4bd3dc1d_24 (x : Record) :
    assess check_96bf4bd3dc1d_24 x = .missing ↔
      x.inScope check_96bf4bd3dc1d_24.office check_96bf4bd3dc1d_24.matter = .yes ∧
      allocation check_96bf4bd3dc1d_24 x = .yes ∧ x.performed check_96bf4bd3dc1d_24.office check_96bf4bd3dc1d_24.matter = .no :=
  missing_iff _ _
example : tests check_96bf4bd3dc1d_24 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《黄山市民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f520884df7129
原文节选
第四条（节选）　住房和城乡建设部门负责依法依规对民宿进行消防设计审查、消防验收、备案和抽查。
直接负责事项
-/
def check_2b9aee0fd7bf_4 : Rule := ⟨.direct, "住房和城乡建设部门", "依法依规对民宿进行消防设计审查、消防验收、备案和抽查"⟩
theorem rule_2b9aee0fd7bf_4 (x : Record) :
    assess check_2b9aee0fd7bf_4 x = .missing ↔
      x.inScope check_2b9aee0fd7bf_4.office check_2b9aee0fd7bf_4.matter = .yes ∧
      allocation check_2b9aee0fd7bf_4 x = .yes ∧ x.performed check_2b9aee0fd7bf_4.office check_2b9aee0fd7bf_4.matter = .no :=
  missing_iff _ _
example : tests check_2b9aee0fd7bf_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《齐云山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a6cc4bf3a59
原文节选
第四条（节选）　市、县人民政府有关职能部门、相关乡（镇）人民政府应当按照各自职责做好风景区的监督管理工作。
职责分工事项
-/
def check_cd4986b2bce7_4 : Rule := ⟨.allocated, "市、县人民政府有关职能部门、相关乡（镇）人民政府", "做好风景区的监督管理工作"⟩
theorem rule_cd4986b2bce7_4 (x : Record) :
    assess check_cd4986b2bce7_4 x = .missing ↔
      x.inScope check_cd4986b2bce7_4.office check_cd4986b2bce7_4.matter = .yes ∧
      allocation check_cd4986b2bce7_4 x = .yes ∧ x.performed check_cd4986b2bce7_4.office check_cd4986b2bce7_4.matter = .no :=
  missing_iff _ _
example : tests check_cd4986b2bce7_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
