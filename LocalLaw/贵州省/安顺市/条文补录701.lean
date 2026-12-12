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

/- 《安顺市亚鲁王非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060e3548040bc
原文节选
第二十条（节选）　县级以上人民政府应当划定亚鲁王文化生态保护区、亚鲁王文化之乡、亚鲁王文化之村保护范围，并设立保护标识标牌。
县级以上职责
-/
def check_4ffdf117a502_20 : Rule := ⟨.countyUp, "县级以上人民政府", "划定亚鲁王文化生态保护区、亚鲁王文化之乡、亚鲁王文化之村保护范围，并设立保护标识标牌", false⟩
theorem rule_4ffdf117a502_20 (xs : List Entry) :
    review check_4ffdf117a502_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4ffdf117a502_20 x :=
  witness _ _
example : tests check_4ffdf117a502_20 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安顺市亚鲁王非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060e3548040bc
原文节选
第二十一条（节选）　县级以上人民政府非物质文化遗产主管部门、民族宗教、住房城乡建设等相关部门应当加强指导、监督和管理。
县级以上职责
-/
def check_4ffdf117a502_21 : Rule := ⟨.countyUp, "县级以上人民政府非物质文化遗产主管部门、民族宗教、住房城乡建设等相关部门", "加强指导、监督和管理", false⟩
theorem rule_4ffdf117a502_21 (xs : List Entry) :
    review check_4ffdf117a502_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4ffdf117a502_21 x :=
  witness _ _
example : tests check_4ffdf117a502_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安顺市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018488671caa52ff
原文节选
第七条（节选）　县级以上人民政府水行政主管部门应当建立浪费水资源、破坏水生态行为的举报、投诉、查处机制，畅通举报电话、电子邮箱、微信公众号等公众监督渠道，接受公众监督。
县级以上职责
-/
def check_6a007f76af87_7 : Rule := ⟨.countyUp, "县级以上人民政府水行政主管部门", "建立浪费水资源、破坏水生态行为的举报、投诉、查处机制，畅通举报电话、电子邮箱、微信公众号等公众监督渠道，接受公众监督", false⟩
theorem rule_6a007f76af87_7 (xs : List Entry) :
    review check_6a007f76af87_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6a007f76af87_7 x :=
  witness _ _
example : tests check_6a007f76af87_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安顺市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018488671caa52ff
原文节选
第十一条（节选）　县级以上人民政府价格主管部门应当动态调整和评估居民生活用水阶梯价格，并采取听证会、论证会等多种形式，充分听取居民和有关方面意见建议。
县级以上职责
-/
def check_6a007f76af87_11 : Rule := ⟨.countyUp, "县级以上人民政府价格主管部门", "动态调整和评估居民生活用水阶梯价格，并采取听证会、论证会等多种形式，充分听取居民和有关方面意见建议", false⟩
theorem rule_6a007f76af87_11 (xs : List Entry) :
    review check_6a007f76af87_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6a007f76af87_11 x :=
  witness _ _
example : tests check_6a007f76af87_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安顺市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e23a0973ee
原文节选
第三十九条（节选）　县级以上人民政府应当每年将城镇山体绿化和修补的目标完成情况向同级人大常委会报告，依法接受监督。
县级以上职责
-/
def check_f5f96acfdd47_39 : Rule := ⟨.countyUp, "县级以上人民政府", "每年将城镇山体绿化和修补的目标完成情况向同级人大常委会报告，依法接受监督", false⟩
theorem rule_f5f96acfdd47_39 (xs : List Entry) :
    review check_f5f96acfdd47_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f5f96acfdd47_39 x :=
  witness _ _
example : tests check_f5f96acfdd47_39 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安顺市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019196a5c98d20a9
原文节选
第二十八条（节选）　县级以上人民政府住房和城乡建设主管部门应当公布举报电话、电子邮箱、微信公众号等，接受公众的监督。
县级以上职责
-/
def check_71817b51683f_28 : Rule := ⟨.countyUp, "县级以上人民政府住房和城乡建设主管部门", "公布举报电话、电子邮箱、微信公众号等，接受公众的监督", false⟩
theorem rule_71817b51683f_28 (xs : List Entry) :
    review check_71817b51683f_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_71817b51683f_28 x :=
  witness _ _
example : tests check_71817b51683f_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安顺市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019196a5c98d20a9
原文节选
第三十条（节选）　县级以上人民政府应当定期向本级人大常委会报告海绵城市建设管理工作开展情况。
县级以上职责
-/
def check_71817b51683f_30 : Rule := ⟨.countyUp, "县级以上人民政府", "定期向本级人大常委会报告海绵城市建设管理工作开展情况", false⟩
theorem rule_71817b51683f_30 (xs : List Entry) :
    review check_71817b51683f_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_71817b51683f_30 x :=
  witness _ _
example : tests check_71817b51683f_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
