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

/- 《日照市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当配合有关部门做好本辖区内旅游资源保护和利用、基础设施维护、旅游安全监督、纠纷处理和文明旅游宣传等工作。
乡镇和街道职责
-/
def check_6d8022041311_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "配合有关部门做好本辖区内旅游资源保护和利用、基础设施维护、旅游安全监督、纠纷处理和文明旅游宣传等工作", false⟩
theorem rule_6d8022041311_4 (xs : List Entry) :
    review check_6d8022041311_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6d8022041311_4 x :=
  witness _ _
example : tests check_6d8022041311_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《日照市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f71cc20bf1775
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当将全民健身工作纳入基层公共服务体系，明确负责全民健身的工作机构和人员，组织、协调本辖区全民健身活动，指导、支持村民委员会、居民委员会开展全民健身工作，根据当地实际举办全民健身运动会。
乡镇和街道职责
-/
def check_786d8fad970a_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "将全民健身工作纳入基层公共服务体系，明确负责全民健身的工作机构和人员，组织、协调本辖区全民健身活动，指导、支持村民委员会、居民委员会开展全民健身工作，根据当地实际举办全民健身运动会", false⟩
theorem rule_786d8fad970a_5 (xs : List Entry) :
    review check_786d8fad970a_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_786d8fad970a_5 x :=
  witness _ _
example : tests check_786d8fad970a_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《日照市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686000e86b12fc
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当将文明行为促进工作纳入工作日程，确定有关机构和人员负责文明行为促进工作。
乡镇和街道职责
-/
def check_bae0ef3174bd_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "将文明行为促进工作纳入工作日程，确定有关机构和人员负责文明行为促进工作", false⟩
theorem rule_bae0ef3174bd_6 (xs : List Entry) :
    review check_bae0ef3174bd_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bae0ef3174bd_6 x :=
  witness _ _
example : tests check_bae0ef3174bd_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《日照市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686000e86b12fc
原文节选
第二十四条（节选）　村民委员会、居民委员会应当通过各类载体和有效形式，开展乡风民风教育，推进移风易俗，抵制陈规陋习。
村居委员会职责
-/
def check_bae0ef3174bd_24 : Rule := ⟨.committees, "村民委员会、居民委员会", "通过各类载体和有效形式，开展乡风民风教育，推进移风易俗，抵制陈规陋习", false⟩
theorem rule_bae0ef3174bd_24 (xs : List Entry) :
    review check_bae0ef3174bd_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bae0ef3174bd_24 x :=
  witness _ _
example : tests check_bae0ef3174bd_24 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《日照市日照绿茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f79ff10a5e57
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当做好本行政区域内茶园管理、鲜叶采摘、加工销售等活动的服务、指导与监督工作。
乡镇和街道职责
-/
def check_c8919a5c769c_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "做好本行政区域内茶园管理、鲜叶采摘、加工销售等活动的服务、指导与监督工作", false⟩
theorem rule_c8919a5c769c_4 (xs : List Entry) :
    review check_c8919a5c769c_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c8919a5c769c_4 x :=
  witness _ _
example : tests check_c8919a5c769c_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《日照市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ea2a2ad416dd
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当配合相关部门落实本辖区内机动车停车管理、共享、宣传等工作，指导村民委员会、居民委员会、业主委员会和物业服务企业等开展停车管理和服务工作。
乡镇和街道职责
-/
def check_59751a7ced43_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "配合相关部门落实本辖区内机动车停车管理、共享、宣传等工作，指导村民委员会、居民委员会、业主委员会和物业服务企业等开展停车管理和服务工作", false⟩
theorem rule_59751a7ced43_6 (xs : List Entry) :
    review check_59751a7ced43_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_59751a7ced43_6 x :=
  witness _ _
example : tests check_59751a7ced43_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文节选
第七十四条（节选）　乡镇人民政府、街道办事处应当建立物业管理协管联系人制度，将社区、公安、生态环境、综合行政执法等有关部门、单位指定的物业管理协管人姓名、职责、联系方式在物业服务区域内显著位置公示。
乡镇和街道职责
-/
def check_72c390d7a7aa_74 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "建立物业管理协管联系人制度，将社区、公安、生态环境、综合行政执法等有关部门、单位指定的物业管理协管人姓名、职责、联系方式在物业服务区域内显著位置公示", false⟩
theorem rule_72c390d7a7aa_74 (xs : List Entry) :
    review check_72c390d7a7aa_74 xs = .conflict ↔ ∃ x ∈ xs, contrary check_72c390d7a7aa_74 x :=
  witness _ _
example : tests check_72c390d7a7aa_74 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《日照市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024103df7691a
原文节选
第四条（节选）　村民委员会、居民委员会应当协助乡镇人民政府、街道办事处做好生活垃圾分类组织、动员、宣传、指导工作。
村居委员会职责
-/
def check_39147acbc030_4 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助乡镇人民政府、街道办事处做好生活垃圾分类组织、动员、宣传、指导工作", false⟩
theorem rule_39147acbc030_4 (xs : List Entry) :
    review check_39147acbc030_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_39147acbc030_4 x :=
  witness _ _
example : tests check_39147acbc030_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《日照市阳光海岸生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02411ad7f6154
原文节选
第十二条（节选）　任何单位、个人应当遵守森林防火制度和防火规定，消除火灾隐患。
普遍义务
-/
def check_1fb9812f3fb9_12 : Rule := ⟨.publicActors, "任何单位、个人", "遵守森林防火制度和防火规定，消除火灾隐患", false⟩
theorem rule_1fb9812f3fb9_12 (xs : List Entry) :
    review check_1fb9812f3fb9_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1fb9812f3fb9_12 x :=
  witness _ _
example : tests check_1fb9812f3fb9_12 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《日照市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02412fd797f3f
原文节选
第十六条（节选）　任何单位和个人不得擅自移动、毁坏饮用水水源保护区边界地理界标、警示标志和隔离设施。
普遍禁止
-/
def check_bf14dc861168_16 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动、毁坏饮用水水源保护区边界地理界标、警示标志和隔离设施", true⟩
theorem rule_bf14dc861168_16 (xs : List Entry) :
    review check_bf14dc861168_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bf14dc861168_16 x :=
  witness _ _
example : tests check_bf14dc861168_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
