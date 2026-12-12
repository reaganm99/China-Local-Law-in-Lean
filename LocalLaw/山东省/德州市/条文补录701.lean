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

/- 《德州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3670e4f64044
原文节选
第三十一条（节选）　各级人民政府和有关部门应当建立差评调查核实、督促整改和反馈机制。
各级职责
-/
def check_8c5dca763ec2_31 : Rule := ⟨.localLevels, "各级人民政府和有关部门", "建立差评调查核实、督促整改和反馈机制", false⟩
theorem rule_8c5dca763ec2_31 (xs : List Entry) :
    review check_8c5dca763ec2_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8c5dca763ec2_31 x :=
  witness _ _
example : tests check_8c5dca763ec2_31 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《德州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f788ab625d6e
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当将全民健身工作纳入基层公共文化服务体系，明确负责全民健身工作的机构和人员，协调辖区内体育场地设施的使用，指导、支持居民委员会、村民委员会开展全民健身活动。
乡镇和街道职责
-/
def check_01a8c92a13f5_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "将全民健身工作纳入基层公共文化服务体系，明确负责全民健身工作的机构和人员，协调辖区内体育场地设施的使用，指导、支持居民委员会、村民委员会开展全民健身活动", false⟩
theorem rule_01a8c92a13f5_4 (xs : List Entry) :
    review check_01a8c92a13f5_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_01a8c92a13f5_4 x :=
  witness _ _
example : tests check_01a8c92a13f5_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《德州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f788ab625d6e
原文节选
第六条（节选）　各级人民政府应当依法提供基本公共体育服务，保障公民参加全民健身活动的权利，并为未成年人、老年人、残疾人等安全参加全民健身活动提供便利和保障。
各级职责
-/
def check_01a8c92a13f5_6 : Rule := ⟨.localLevels, "各级人民政府", "依法提供基本公共体育服务，保障公民参加全民健身活动的权利，并为未成年人、老年人、残疾人等安全参加全民健身活动提供便利和保障", false⟩
theorem rule_01a8c92a13f5_6 (xs : List Entry) :
    review check_01a8c92a13f5_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_01a8c92a13f5_6 x :=
  witness _ _
example : tests check_01a8c92a13f5_6 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《德州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f788ab625d6e
原文节选
第七条（节选）　各级人民政府和体育、教育、卫生健康等部门应当加强全民健身教育宣传，增强公民健身意识，弘扬健康理念。
各级职责
-/
def check_01a8c92a13f5_7 : Rule := ⟨.localLevels, "各级人民政府和体育、教育、卫生健康等部门", "加强全民健身教育宣传，增强公民健身意识，弘扬健康理念", false⟩
theorem rule_01a8c92a13f5_7 (xs : List Entry) :
    review check_01a8c92a13f5_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_01a8c92a13f5_7 x :=
  witness _ _
example : tests check_01a8c92a13f5_7 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《德州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f788ab625d6e
原文节选
第二十五条（节选）　乡镇人民政府、街道办事处应当定期举办社区运动会。
乡镇和街道职责
-/
def check_01a8c92a13f5_25 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "定期举办社区运动会", false⟩
theorem rule_01a8c92a13f5_25 (xs : List Entry) :
    review check_01a8c92a13f5_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_01a8c92a13f5_25 x :=
  witness _ _
example : tests check_01a8c92a13f5_25 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《德州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f788ab625d6e
原文节选
第三十三条（节选）　任何单位和个人不得截留、挤占、挪用或者擅自调整。
普遍禁止
-/
def check_01a8c92a13f5_33 : Rule := ⟨.publicActors, "任何单位和个人", "截留、挤占、挪用或者擅自调整", true⟩
theorem rule_01a8c92a13f5_33 (xs : List Entry) :
    review check_01a8c92a13f5_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_01a8c92a13f5_33 x :=
  witness _ _
example : tests check_01a8c92a13f5_33 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《德州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742dc86ccd786f
原文节选
第七条（节选）　居民委员会、村民委员会应当协助有关部门开展依法养犬、文明养犬宣传教育，引导、督促养犬人遵守养犬行为规范，调解因养犬引起的纠纷，劝阻违法养犬行为。
村居委员会职责
-/
def check_8d0b85326c95_7 : Rule := ⟨.committees, "居民委员会、村民委员会", "协助有关部门开展依法养犬、文明养犬宣传教育，引导、督促养犬人遵守养犬行为规范，调解因养犬引起的纠纷，劝阻违法养犬行为", false⟩
theorem rule_8d0b85326c95_7 (xs : List Entry) :
    review check_8d0b85326c95_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8d0b85326c95_7 x :=
  witness _ _
example : tests check_8d0b85326c95_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第六条（节选）　居民委员会、村民委员会应当发挥基层群众性自治组织的功能和优势，协助做好养老服务保障工作。
村居委员会职责
-/
def check_ea2533851d58_6 : Rule := ⟨.committees, "居民委员会、村民委员会", "发挥基层群众性自治组织的功能和优势，协助做好养老服务保障工作", false⟩
theorem rule_ea2533851d58_6 (xs : List Entry) :
    review check_ea2533851d58_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ea2533851d58_6 x :=
  witness _ _
example : tests check_ea2533851d58_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《德州市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635169a9b204b
原文节选
第十四条（节选）　各级人民政府及其有关部门应当组织开展反餐饮浪费法律、法规以及相关标准、规范和知识的宣传教育，将反餐饮浪费作为世界粮食日、全国粮食安全宣传周、全省反食品浪费宣传周的重要内容。
各级职责
-/
def check_7762918f51a3_14 : Rule := ⟨.localLevels, "各级人民政府及其有关部门", "组织开展反餐饮浪费法律、法规以及相关标准、规范和知识的宣传教育，将反餐饮浪费作为世界粮食日、全国粮食安全宣传周、全省反食品浪费宣传周的重要内容", false⟩
theorem rule_7762918f51a3_14 (xs : List Entry) :
    review check_7762918f51a3_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7762918f51a3_14 x :=
  witness _ _
example : tests check_7762918f51a3_14 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《德州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf4821d62c6d
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当按照职责配合做好城乡供水相关工作。
乡镇和街道职责
-/
def check_85f4f6db0340_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责配合做好城乡供水相关工作", false⟩
theorem rule_85f4f6db0340_4 (xs : List Entry) :
    review check_85f4f6db0340_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_85f4f6db0340_4 x :=
  witness _ _
example : tests check_85f4f6db0340_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《德州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf4821d62c6d
原文节选
第十一条（节选）　任何单位和个人不得擅自改变依法确定的城乡供水工程建设用地用途。
普遍禁止
-/
def check_85f4f6db0340_11 : Rule := ⟨.publicActors, "任何单位和个人", "擅自改变依法确定的城乡供水工程建设用地用途", true⟩
theorem rule_85f4f6db0340_11 (xs : List Entry) :
    review check_85f4f6db0340_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_85f4f6db0340_11 x :=
  witness _ _
example : tests check_85f4f6db0340_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《德州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017820544e6e3a1f
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当按照职责，负责做好本辖区内的文明行为促进工作。
乡镇和街道职责
-/
def check_ca88c5c4a100_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责，负责做好本辖区内的文明行为促进工作", false⟩
theorem rule_ca88c5c4a100_5 (xs : List Entry) :
    review check_ca88c5c4a100_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ca88c5c4a100_5 x :=
  witness _ _
example : tests check_ca88c5c4a100_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《德州市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686003a03612ff
原文节选
第十三条（节选）　任何单位和个人不得擅自变更文物保护单位的名称和级别。
普遍禁止
-/
def check_493a620375db_13 : Rule := ⟨.publicActors, "任何单位和个人", "擅自变更文物保护单位的名称和级别", true⟩
theorem rule_493a620375db_13 (xs : List Entry) :
    review check_493a620375db_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_493a620375db_13 x :=
  witness _ _
example : tests check_493a620375db_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《德州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed8c63d364b3f
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当按照职责协助做好本区域内的燃气管理工作。
乡镇和街道职责
-/
def check_02cc5790fb53_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责协助做好本区域内的燃气管理工作", false⟩
theorem rule_02cc5790fb53_3 (xs : List Entry) :
    review check_02cc5790fb53_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_02cc5790fb53_3 x :=
  witness _ _
example : tests check_02cc5790fb53_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《德州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02423e3be6aa4
原文节选
第十七条（节选）　居民委员会、村民委员会应当配合乡镇人民政府和街道办事处做好生活垃圾分类的宣传、落实工作，引导居民、村民将生活垃圾分类投放行为规范纳入居民公约、村规民约，动员、指导、督促居民、村民开展生活垃圾分类投放工作。
村居委员会职责
-/
def check_5258097beab7_17 : Rule := ⟨.committees, "居民委员会、村民委员会", "配合乡镇人民政府和街道办事处做好生活垃圾分类的宣传、落实工作，引导居民、村民将生活垃圾分类投放行为规范纳入居民公约、村规民约，动员、指导、督促居民、村民开展生活垃圾分类投放工作", false⟩
theorem rule_5258097beab7_17 (xs : List Entry) :
    review check_5258097beab7_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5258097beab7_17 x :=
  witness _ _
example : tests check_5258097beab7_17 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《德州市粮食生产促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f784258350ba
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当落实耕地保护和粮食生产政策措施，组织村民委员会、居民委员会、农村集体经济组织等做好粮食生产相关工作。
乡镇和街道职责
-/
def check_26e356267ebd_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "落实耕地保护和粮食生产政策措施，组织村民委员会、居民委员会、农村集体经济组织等做好粮食生产相关工作", false⟩
theorem rule_26e356267ebd_4 (xs : List Entry) :
    review check_26e356267ebd_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_26e356267ebd_4 x :=
  witness _ _
example : tests check_26e356267ebd_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《德州市粮食生产促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f784258350ba
原文节选
第三十条（节选）　各级人民政府应当落实国家规定，保障和改善县、乡镇农业技术推广人员的工作条件、生活条件和待遇补贴，保持队伍的稳定。
各级职责
-/
def check_26e356267ebd_30 : Rule := ⟨.localLevels, "各级人民政府", "落实国家规定，保障和改善县、乡镇农业技术推广人员的工作条件、生活条件和待遇补贴，保持队伍的稳定", false⟩
theorem rule_26e356267ebd_30 (xs : List Entry) :
    review check_26e356267ebd_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_26e356267ebd_30 x :=
  witness _ _
example : tests check_26e356267ebd_30 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《德州市粮食生产促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f784258350ba
原文节选
第三十八条（节选）　各级人民政府应当强化财政资金监督管理，全面实施预算绩效管理，提高财政资金使用效益。
各级职责
-/
def check_26e356267ebd_38 : Rule := ⟨.localLevels, "各级人民政府", "强化财政资金监督管理，全面实施预算绩效管理，提高财政资金使用效益", false⟩
theorem rule_26e356267ebd_38 (xs : List Entry) :
    review check_26e356267ebd_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_26e356267ebd_38 x :=
  witness _ _
example : tests check_26e356267ebd_38 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
