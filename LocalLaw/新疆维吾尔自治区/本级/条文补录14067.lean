import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175c1258fff75cb
原文节选
第三十三条（节选）　乡、民族乡、镇人民代表大会主席、副主席及主席团成员联系本级人民代表大会代表，协助各级人大代表混合编组、多级联动，通过代表小组活动、代表接待日、议政日、联系选民、走访群众等方式，征求群众的意见建议，
列明手段与对应事项核对
-/
def check_6407868738d0_33 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会主席、副主席及主席团成员联系本级人民代表大会代表，协助各级人大代表混合编组、多级联动，通过", ["代表小组活动", "代表接待日", "议政日", "联系选民", "走访群众"], "方式", "征求群众的意见建议"⟩
theorem rule_6407868738d0_33 (e : Evidence) :
    review check_6407868738d0_33 e = .listed ↔ matched check_6407868738d0_33 e :=
  listed_iff check_6407868738d0_33 e
example : tests check_6407868738d0_33 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《新疆维吾尔自治区人民代表大会代表建议、批评和意见办理规则》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b662f4a774bda
原文节选
第四条（节选）　代表应当坚持以人民为中心的发展思想，忠实代表人民的利益和意志，通过专题调研、视察、代表小组活动和进人大代表之家、人大代表工作室、人大代表联络站联系群众等形式，深入实际，
列明手段与对应事项核对
-/
def check_2f7eb99c2b52_4 : Rule :=
  ⟨"代表应当坚持以人民为中心的发展思想，忠实代表人民的利益和意志，通过", ["专题调研", "视察", "代表小组活动和进人大代表之家", "人大代表工作室", "人大代表联络站联系群众"], "形式", "深入实际"⟩
theorem rule_2f7eb99c2b52_4 (e : Evidence) :
    review check_2f7eb99c2b52_4 e = .listed ↔ matched check_2f7eb99c2b52_4 e :=
  listed_iff check_2f7eb99c2b52_4 e
example : tests check_2f7eb99c2b52_4 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605a87a72660
原文节选
第二十八条（节选）　政府设立的研究开发机构、高等院校通过在技术交易市场挂牌交易、拍卖等方式确定科技成果价格，
列明手段与对应事项核对
-/
def check_949a73e321a1_28 : Rule :=
  ⟨"政府设立的研究开发机构、高等院校通过", ["在技术交易市场挂牌交易", "拍卖"], "方式", "确定科技成果价格"⟩
theorem rule_949a73e321a1_28 (e : Evidence) :
    review check_949a73e321a1_28 e = .listed ↔ matched check_949a73e321a1_28 e :=
  listed_iff check_949a73e321a1_28 e
example : tests check_949a73e321a1_28 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《新疆维吾尔自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a63dffa67dd
原文节选
第十八条（节选）　非公共信用信息是指信用服务机构、行业协会商会以及其他企业事业单位和组织、自然人，在生产经营活动中产生或者获取的信用信息以及通过声明、自我申报、承诺等形式提供的自身信息。
列明手段与对应事项核对
-/
def check_e1a22fb29741_18 : Rule :=
  ⟨"非公共信用信息是指信用服务机构、行业协会商会以及其他企业事业单位和组织、自然人，在生产经营活动中产生或者获取的信用信息以及通过", ["声明", "自我申报", "承诺"], "形式", "提供的自身信息"⟩
theorem rule_e1a22fb29741_18 (e : Evidence) :
    review check_e1a22fb29741_18 e = .listed ↔ matched check_e1a22fb29741_18 e :=
  listed_iff check_e1a22fb29741_18 e
example : tests check_e1a22fb29741_18 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《新疆维吾尔自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
原文节选
第十九条（节选）　采取给予财政补贴、引导金融机构提供贷款、保险服务等方式扶持和培育从事粮食生产的大户、家庭农场、农民专业合作社等新型农业经营主体以及从事农机植保等社会化服务主体，
列明手段与对应事项核对
-/
def check_66cf3fe83bc4_19 : Rule :=
  ⟨"采取", ["给予财政补贴", "引导金融机构提供贷款", "保险服务"], "方式", "扶持和培育从事粮食生产的大户、家庭农场、农民专业合作社等新型农业经营主体以及从事农机植保等社会化服务主体"⟩
theorem rule_66cf3fe83bc4_19 (e : Evidence) :
    review check_66cf3fe83bc4_19 e = .listed ↔ matched check_66cf3fe83bc4_19 e :=
  listed_iff check_66cf3fe83bc4_19 e
example : tests check_66cf3fe83bc4_19 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
