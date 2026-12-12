import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《菏泽市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc77d2465502
原文节选
第二十九条（节选）　乡镇人民政府、街道办事处应当围绕本辖区诉求反映集中的问题，组织村民委员会、居民委员会、企业事业单位、社会团体等，运用民主协商机制，推动基层社会主动治理。
乡镇和街道职责
-/
def check_53de64e33115_29 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "围绕本辖区诉求反映集中的问题，组织村民委员会、居民委员会、企业事业单位、社会团体等，运用民主协商机制，推动基层社会主动治理", false⟩
theorem rule_53de64e33115_29 (xs : List Entry) :
    review check_53de64e33115_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_53de64e33115_29 x :=
  witness _ _
example : tests check_53de64e33115_29 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《菏泽市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352026301dc8
原文节选
第二十四条（节选）　乡镇人民政府、街道办事处应当建立困境儿童、乡村留守儿童信息台账，实行动态管理，为儿童保障工作提供信息支持。
乡镇和街道职责
-/
def check_6fca230784dc_24 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "建立困境儿童、乡村留守儿童信息台账，实行动态管理，为儿童保障工作提供信息支持", false⟩
theorem rule_6fca230784dc_24 (xs : List Entry) :
    review check_6fca230784dc_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6fca230784dc_24 x :=
  witness _ _
example : tests check_6fca230784dc_24 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《菏泽市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1816904fa3
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当配合相关部门做好养犬管理工作。
乡镇和街道职责
-/
def check_617c9c77aa82_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "配合相关部门做好养犬管理工作", false⟩
theorem rule_617c9c77aa82_4 (xs : List Entry) :
    review check_617c9c77aa82_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_617c9c77aa82_4 x :=
  witness _ _
example : tests check_617c9c77aa82_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《菏泽市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1816904fa3
原文节选
第六条（节选）　居民委员会、村民委员会应当引导和督促养犬人履行免疫和登记等义务，配合相关部门做好养犬日常管理工作，及时调解因养犬引起的纠纷。
村居委员会职责
-/
def check_617c9c77aa82_6 : Rule := ⟨.committees, "居民委员会、村民委员会", "引导和督促养犬人履行免疫和登记等义务，配合相关部门做好养犬日常管理工作，及时调解因养犬引起的纠纷", false⟩
theorem rule_617c9c77aa82_6 (xs : List Entry) :
    review check_617c9c77aa82_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_617c9c77aa82_6 x :=
  witness _ _
example : tests check_617c9c77aa82_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《菏泽市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246a22446b60
原文节选
第四十一条（节选）　任何单位和个人都应当依法在指定的地点分类投放生活垃圾。
普遍义务
-/
def check_8a8b041c14cb_41 : Rule := ⟨.publicActors, "任何单位和个人都", "依法在指定的地点分类投放生活垃圾", false⟩
theorem rule_8a8b041c14cb_41 (xs : List Entry) :
    review check_8a8b041c14cb_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8a8b041c14cb_41 x :=
  witness _ _
example : tests check_8a8b041c14cb_41 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《菏泽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246b3d076b67
原文节选
第七条（节选）　任何单位和个人应当遵守国家和地方大气环境保护法律法规。
普遍义务
-/
def check_27cc98f88101_7 : Rule := ⟨.publicActors, "任何单位和个人", "遵守国家和地方大气环境保护法律法规", false⟩
theorem rule_27cc98f88101_7 (xs : List Entry) :
    review check_27cc98f88101_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_27cc98f88101_7 x :=
  witness _ _
example : tests check_27cc98f88101_7 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《菏泽市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702df653e54a12
原文节选
第四条（节选）　村民委员会、居民委员会应当配合做好文明行为促进工作。
村居委员会职责
-/
def check_a34fb5399ec2_4 : Rule := ⟨.committees, "村民委员会、居民委员会", "配合做好文明行为促进工作", false⟩
theorem rule_a34fb5399ec2_4 (xs : List Entry) :
    review check_a34fb5399ec2_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a34fb5399ec2_4 x :=
  witness _ _
example : tests check_a34fb5399ec2_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《菏泽市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186e408179764ae
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当配合有关部门做好本辖区内促进旅游业发展的相关工作。
乡镇和街道职责
-/
def check_309a301c4f9c_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "配合有关部门做好本辖区内促进旅游业发展的相关工作", false⟩
theorem rule_309a301c4f9c_6 (xs : List Entry) :
    review check_309a301c4f9c_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_309a301c4f9c_6 x :=
  witness _ _
example : tests check_309a301c4f9c_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《菏泽市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e103cfd22079d
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当将烟花爆竹燃放管理纳入社会治安综合治理工作范围，做好本辖区烟花爆竹燃放管理工作。
乡镇和街道职责
-/
def check_2939248d8d4e_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "将烟花爆竹燃放管理纳入社会治安综合治理工作范围，做好本辖区烟花爆竹燃放管理工作", false⟩
theorem rule_2939248d8d4e_3 (xs : List Entry) :
    review check_2939248d8d4e_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2939248d8d4e_3 x :=
  witness _ _
example : tests check_2939248d8d4e_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《菏泽市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166c7bcc9600c00
原文节选
第六条（节选）　村（居）民委员会应当配合所在地人民政府做好非物质文化遗产保护、保存工作。
村居委员会职责
-/
def check_051a3892848a_6 : Rule := ⟨.committees, "村（居）民委员会", "配合所在地人民政府做好非物质文化遗产保护、保存工作", false⟩
theorem rule_051a3892848a_6 (xs : List Entry) :
    review check_051a3892848a_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_051a3892848a_6 x :=
  witness _ _
example : tests check_051a3892848a_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《菏泽市黄河水资源节约集约利用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11904934fd5
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当配合做好黄河水资源节约集约利用相关工作。
乡镇和街道职责
-/
def check_dcde4a77fc55_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "配合做好黄河水资源节约集约利用相关工作", false⟩
theorem rule_dcde4a77fc55_4 (xs : List Entry) :
    review check_dcde4a77fc55_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dcde4a77fc55_4 x :=
  witness _ _
example : tests check_dcde4a77fc55_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
