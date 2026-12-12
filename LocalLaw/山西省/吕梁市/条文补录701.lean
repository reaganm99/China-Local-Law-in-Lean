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

/- 《吕梁市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea6a615f5d0c
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当协助做好本辖区中小学校、幼儿园规划建设工作。
乡镇和街道职责
-/
def check_937947e8bcaf_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "协助做好本辖区中小学校、幼儿园规划建设工作", false⟩
theorem rule_937947e8bcaf_4 (xs : List Entry) :
    review check_937947e8bcaf_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_937947e8bcaf_4 x :=
  witness _ _
example : tests check_937947e8bcaf_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吕梁市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea6a615f5d0c
原文节选
第十七条（节选）　任何单位和个人不得侵占、截留或者挪用中小学校、幼儿园建设资金。
普遍禁止
-/
def check_937947e8bcaf_17 : Rule := ⟨.publicActors, "任何单位和个人", "侵占、截留或者挪用中小学校、幼儿园建设资金", true⟩
theorem rule_937947e8bcaf_17 (xs : List Entry) :
    review check_937947e8bcaf_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_937947e8bcaf_17 x :=
  witness _ _
example : tests check_937947e8bcaf_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吕梁市停车条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860afb14fd391a
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当配合有关部门做好本辖区内的停车管理工作，指导、支持、协调村（居）民委员会开展停车设施和停车行为的管理。
乡镇和街道职责
-/
def check_c0ab153d938a_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "配合有关部门做好本辖区内的停车管理工作，指导、支持、协调村（居）民委员会开展停车设施和停车行为的管理", false⟩
theorem rule_c0ab153d938a_4 (xs : List Entry) :
    review check_c0ab153d938a_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c0ab153d938a_4 x :=
  witness _ _
example : tests check_c0ab153d938a_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吕梁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73a7a25a70ce
原文节选
第二十五条（节选）　任何单位和个人不得擅自移动或者损毁古树名木保护牌和保护设施。
普遍禁止
-/
def check_b1187f136563_25 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动或者损毁古树名木保护牌和保护设施", true⟩
theorem rule_b1187f136563_25 (xs : List Entry) :
    review check_b1187f136563_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b1187f136563_25 x :=
  witness _ _
example : tests check_b1187f136563_25 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吕梁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7559209217a0
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当根据上级人民政府工作安排，开展大气污染防治工作。
乡镇和街道职责
-/
def check_b0b99f4349c8_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "根据上级人民政府工作安排，开展大气污染防治工作", false⟩
theorem rule_b0b99f4349c8_4 (xs : List Entry) :
    review check_b0b99f4349c8_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b0b99f4349c8_4 x :=
  witness _ _
example : tests check_b0b99f4349c8_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吕梁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e
原文节选
第六条（节选）　村（居）民委员会应当引导村（居）民将文明行为纳入居民公约、村规民约，协助做好文明行为促进相关工作。
村居委员会职责
-/
def check_bc072e6bf9dd_6 : Rule := ⟨.committees, "村（居）民委员会", "引导村（居）民将文明行为纳入居民公约、村规民约，协助做好文明行为促进相关工作", false⟩
theorem rule_bc072e6bf9dd_6 (xs : List Entry) :
    review check_bc072e6bf9dd_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bc072e6bf9dd_6 x :=
  witness _ _
example : tests check_bc072e6bf9dd_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吕梁市村民自建房用作经营场所质量安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd39cf3f35870
原文节选
第四条（节选）　村（居）民委员会应当在乡(镇)人民政府、街道办事处指导下，开展村民自建房用作经营场所的政策宣传教育、质量安全隐患排查工作。
村居委员会职责
-/
def check_5dbc1ac5490f_4 : Rule := ⟨.committees, "村（居）民委员会", "在乡(镇)人民政府、街道办事处指导下，开展村民自建房用作经营场所的政策宣传教育、质量安全隐患排查工作", false⟩
theorem rule_5dbc1ac5490f_4 (xs : List Entry) :
    review check_5dbc1ac5490f_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5dbc1ac5490f_4 x :=
  witness _ _
example : tests check_5dbc1ac5490f_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吕梁市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c4d4bdf68f6
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当在其职责范围内，负责本辖区内水土保持相关工作。
乡镇和街道职责
-/
def check_c433522ff25f_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "在其职责范围内，负责本辖区内水土保持相关工作", false⟩
theorem rule_c433522ff25f_4 (xs : List Entry) :
    review check_c433522ff25f_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c433522ff25f_4 x :=
  witness _ _
example : tests check_c433522ff25f_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吕梁市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e03cdda116d7
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当做好辖区内饮用水安全、农业和农村水污染防治、入河排污口整治、环境基础设施建设运行等相关工作。
乡镇和街道职责
-/
def check_f9920f949fbf_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "做好辖区内饮用水安全、农业和农村水污染防治、入河排污口整治、环境基础设施建设运行等相关工作", false⟩
theorem rule_f9920f949fbf_4 (xs : List Entry) :
    review check_f9920f949fbf_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f9920f949fbf_4 x :=
  witness _ _
example : tests check_f9920f949fbf_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吕梁市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ecc78a21143
原文节选
第六条（节选）　村（居）民委员会应当通过村规民约或者居民公约，引导村（居）民自觉维护河道环境，协助做好河道清淤疏浚和保洁等工作。
村居委员会职责
-/
def check_18b4a453138b_6 : Rule := ⟨.committees, "村（居）民委员会", "通过村规民约或者居民公约，引导村（居）民自觉维护河道环境，协助做好河道清淤疏浚和保洁等工作", false⟩
theorem rule_18b4a453138b_6 (xs : List Entry) :
    review check_18b4a453138b_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_18b4a453138b_6 x :=
  witness _ _
example : tests check_18b4a453138b_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吕梁市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169faaa22156fcd
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当督促电梯使用单位落实电梯安全管理制度，协助有关部门做好电梯安全监督管理工作。
乡镇和街道职责
-/
def check_b33ce7ed29b7_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "督促电梯使用单位落实电梯安全管理制度，协助有关部门做好电梯安全监督管理工作", false⟩
theorem rule_b33ce7ed29b7_4 (xs : List Entry) :
    review check_b33ce7ed29b7_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b33ce7ed29b7_4 x :=
  witness _ _
example : tests check_b33ce7ed29b7_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吕梁市碛口古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e0338a5016bc
原文节选
第十四条（节选）　任何单位和个人不得妨碍消防通道和损坏消防设施。
普遍禁止
-/
def check_f835dac31e6c_14 : Rule := ⟨.publicActors, "任何单位和个人", "妨碍消防通道和损坏消防设施", true⟩
theorem rule_f835dac31e6c_14 (xs : List Entry) :
    review check_f835dac31e6c_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f835dac31e6c_14 x :=
  witness _ _
example : tests check_f835dac31e6c_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吕梁市禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd3a4833559ad
原文节选
第五条（节选）　村（居）民委员会应当协助乡（镇）人民政府、街道办事处做好禁牧休牧相关工作，引导村（居）民合理利用自然资源，强化自我约束和管理。
村居委员会职责
-/
def check_8d38ffc76a67_5 : Rule := ⟨.committees, "村（居）民委员会", "协助乡（镇）人民政府、街道办事处做好禁牧休牧相关工作，引导村（居）民合理利用自然资源，强化自我约束和管理", false⟩
theorem rule_8d38ffc76a67_5 (xs : List Entry) :
    review check_8d38ffc76a67_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8d38ffc76a67_5 x :=
  witness _ _
example : tests check_8d38ffc76a67_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吕梁市禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd3a4833559ad
原文节选
第十三条（节选）　乡（镇）人民政府、街道办事处应当对辖区内的草食性牲畜存栏数进行全面统计，建立养殖户管理档案，利用信息化手段，推行禁牧休牧日常工作动态管理。
乡镇和街道职责
-/
def check_8d38ffc76a67_13 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "对辖区内的草食性牲畜存栏数进行全面统计，建立养殖户管理档案，利用信息化手段，推行禁牧休牧日常工作动态管理", false⟩
theorem rule_8d38ffc76a67_13 (xs : List Entry) :
    review check_8d38ffc76a67_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8d38ffc76a67_13 x :=
  witness _ _
example : tests check_8d38ffc76a67_13 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
