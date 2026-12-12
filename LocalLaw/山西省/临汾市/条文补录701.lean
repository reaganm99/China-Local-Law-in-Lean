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

/- 《临汾市农村环境卫生综合治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239e78672934
原文节选
第八条（节选）　各级人民政府、村民委员会应当将培养社会公德、提高村民环境卫生意识作为培育和践行社会主义核心价值观、开展农村精神文明建设的重要内容，引导农村居民养成良好的卫生行为和文明习惯，形成社会共同关注、公众共同参与农村环境卫生综合治理的文明风尚。
各级职责
-/
def check_d2161f2e7789_8 : Rule := ⟨.localLevels, "各级人民政府、村民委员会", "将培养社会公德、提高村民环境卫生意识作为培育和践行社会主义核心价值观、开展农村精神文明建设的重要内容，引导农村居民养成良好的卫生行为和文明习惯，形成社会共同关注、公众共同参与农村环境卫生综合治理的文明风尚", false⟩
theorem rule_d2161f2e7789_8 (xs : List Entry) :
    review check_d2161f2e7789_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d2161f2e7789_8 x :=
  witness _ _
example : tests check_d2161f2e7789_8 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《临汾市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e80ee91fb1f2d
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处应当配合有关部门开展养犬管理工作。
乡镇和街道职责
-/
def check_35e55a0b33be_6 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "配合有关部门开展养犬管理工作", false⟩
theorem rule_35e55a0b33be_6 (xs : List Entry) :
    review check_35e55a0b33be_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_35e55a0b33be_6 x :=
  witness _ _
example : tests check_35e55a0b33be_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《临汾市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e6ddb2b4238c9
原文节选
第四条（节选）　村（居）民委员会应当协助乡镇人民政府、街道办事处开展城市生活垃圾分类管理工作。
村居委员会职责
-/
def check_fd6de7a768f1_4 : Rule := ⟨.committees, "村（居）民委员会", "协助乡镇人民政府、街道办事处开展城市生活垃圾分类管理工作", false⟩
theorem rule_fd6de7a768f1_4 (xs : List Entry) :
    review check_fd6de7a768f1_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fd6de7a768f1_4 x :=
  witness _ _
example : tests check_fd6de7a768f1_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《临汾市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e6ddb2b4238c9
原文节选
第二十八条（节选）　乡镇人民政府、街道办事处应当对辖区内的城市生活垃圾分类投放、收集等工作开展经常性检查。
乡镇和街道职责
-/
def check_fd6de7a768f1_28 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "对辖区内的城市生活垃圾分类投放、收集等工作开展经常性检查", false⟩
theorem rule_fd6de7a768f1_28 (xs : List Entry) :
    review check_fd6de7a768f1_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fd6de7a768f1_28 x :=
  witness _ _
example : tests check_fd6de7a768f1_28 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当根据县级以上人民政府和有关部门的工作安排做好本辖区的大气污染防治工作。
乡镇和街道职责
-/
def check_d442be7e0010_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "根据县级以上人民政府和有关部门的工作安排做好本辖区的大气污染防治工作", false⟩
theorem rule_d442be7e0010_4 (xs : List Entry) :
    review check_d442be7e0010_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d442be7e0010_4 x :=
  witness _ _
example : tests check_d442be7e0010_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《临汾市建筑工程施工扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239dc4002932
原文节选
第九条（节选）　县级以上人民政府生态环境、住房城乡建设、城市管理行政主管部门应当设立并公布投诉举报电话、电子邮箱，及时受理社会公众对建筑工程施工扬尘污染的投诉和举报，及时调查处理，并将处理结果告知投诉人或者举报人。
县级以上职责
-/
def check_d3f127b8f70e_9 : Rule := ⟨.countyUp, "县级以上人民政府生态环境、住房城乡建设、城市管理行政主管部门", "设立并公布投诉举报电话、电子邮箱，及时受理社会公众对建筑工程施工扬尘污染的投诉和举报，及时调查处理，并将处理结果告知投诉人或者举报人", false⟩
theorem rule_d3f127b8f70e_9 (xs : List Entry) :
    review check_d3f127b8f70e_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d3f127b8f70e_9 x :=
  witness _ _
example : tests check_d3f127b8f70e_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《临汾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6a8b7ae1a77
原文节选
第六条（节选）　村（居）民委员会应当加强文明行为的宣传引导，协助做好文明行为促进工作。
村居委员会职责
-/
def check_f2d790909ac1_6 : Rule := ⟨.committees, "村（居）民委员会", "加强文明行为的宣传引导，协助做好文明行为促进工作", false⟩
theorem rule_f2d790909ac1_6 (xs : List Entry) :
    review check_f2d790909ac1_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f2d790909ac1_6 x :=
  witness _ _
example : tests check_f2d790909ac1_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《临汾市文物建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fc8e30c018fe15b95685328
原文节选
第五条（节选）　村民委员会、居民委员会应当配合文物行政主管部门加强村（居）民文物建筑消防宣传教育。
村居委员会职责
-/
def check_ba257292c685_5 : Rule := ⟨.committees, "村民委员会、居民委员会", "配合文物行政主管部门加强村（居）民文物建筑消防宣传教育", false⟩
theorem rule_ba257292c685_5 (xs : List Entry) :
    review check_ba257292c685_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ba257292c685_5 x :=
  witness _ _
example : tests check_ba257292c685_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《临汾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12223054077f
原文节选
第三条（节选）　乡（镇）人民政府、街道办事处应当督促辖区单位落实电动自行车的交通安全和消防安全责任。
乡镇和街道职责
-/
def check_b2dfcd624314_3 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "督促辖区单位落实电动自行车的交通安全和消防安全责任", false⟩
theorem rule_b2dfcd624314_3 (xs : List Entry) :
    review check_b2dfcd624314_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b2dfcd624314_3 x :=
  witness _ _
example : tests check_b2dfcd624314_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《临汾市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860adbb58631d8
原文节选
第五条（节选）　村民委员会、居民委员会应当配合做好红色文化资源的宣传、教育和引导工作。
村居委员会职责
-/
def check_91d93685b12e_5 : Rule := ⟨.committees, "村民委员会、居民委员会", "配合做好红色文化资源的宣传、教育和引导工作", false⟩
theorem rule_91d93685b12e_5 (xs : List Entry) :
    review check_91d93685b12e_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_91d93685b12e_5 x :=
  witness _ _
example : tests check_91d93685b12e_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《临汾市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860adbb58631d8
原文节选
第十条（节选）　任何组织和个人不得擅自设置、移动、刻划、涂抹、损毁、拆除红色文化资源保护标志。
普遍禁止
-/
def check_91d93685b12e_10 : Rule := ⟨.publicActors, "任何组织和个人", "擅自设置、移动、刻划、涂抹、损毁、拆除红色文化资源保护标志", true⟩
theorem rule_91d93685b12e_10 (xs : List Entry) :
    review check_91d93685b12e_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_91d93685b12e_10 x :=
  witness _ _
example : tests check_91d93685b12e_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《临汾市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239f6cde24f5
原文节选
第六条（节选）　村（居）民委员会应当协助人民政府和有关行政主管部门做好饮用水水源保护的有关工作，制订保护饮用水水源的村规民约、居民公约，引导村（居）民参与饮用水水源的保护工作。
村居委员会职责
-/
def check_95c4083e6d74_6 : Rule := ⟨.committees, "村（居）民委员会", "协助人民政府和有关行政主管部门做好饮用水水源保护的有关工作，制订保护饮用水水源的村规民约、居民公约，引导村（居）民参与饮用水水源的保护工作", false⟩
theorem rule_95c4083e6d74_6 (xs : List Entry) :
    review check_95c4083e6d74_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_95c4083e6d74_6 x :=
  witness _ _
example : tests check_95c4083e6d74_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《临汾市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239f6cde24f5
原文节选
第十四条（节选）　任何单位和个人不得擅自移动、毁坏饮用水水源保护区边界地理界标、警示标志和隔离设施。
普遍禁止
-/
def check_95c4083e6d74_14 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动、毁坏饮用水水源保护区边界地理界标、警示标志和隔离设施", true⟩
theorem rule_95c4083e6d74_14 (xs : List Entry) :
    review check_95c4083e6d74_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_95c4083e6d74_14 x :=
  witness _ _
example : tests check_95c4083e6d74_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《临汾市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239f6cde24f5
原文节选
第三十四条（节选）　县级以上地方人民政府应当组织有关部门监测、评估本行政区域饮用水水源、供水单位供水和用户水龙头出水的水质等饮用水安全状况，至少每季度向社会公开一次饮用水安全状况信息县（市、区）生态环境行政主管部门通过门户网站或者当地主要媒体，每季度定期发布饮用水水源水质监测信息。
县级以上职责
-/
def check_95c4083e6d74_34 : Rule := ⟨.countyUp, "县级以上地方人民政府", "组织有关部门监测、评估本行政区域饮用水水源、供水单位供水和用户水龙头出水的水质等饮用水安全状况，至少每季度向社会公开一次饮用水安全状况信息县（市、区）生态环境行政主管部门通过门户网站或者当地主要媒体，每季度定期发布饮用水水源水质监测信息", false⟩
theorem rule_95c4083e6d74_34 (xs : List Entry) :
    review check_95c4083e6d74_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_95c4083e6d74_34 x :=
  witness _ _
example : tests check_95c4083e6d74_34 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
