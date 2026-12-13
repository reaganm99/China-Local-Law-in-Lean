import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第二十三条（节选）　编制市、县（市）区、乡镇（街道）三级政务服务事项清单和办事指南，通过在线政务服务平台、移动终端、线下政务服务机构等渠道发布并及时更新。
列明手段与对应事项核对
-/
def check_45549668c7df_23 : Rule :=
  ⟨"编制市、县（市）区、乡镇（街道）三级政务服务事项清单和办事指南，通过", ["在线政务服务平台", "移动终端", "线下政务服务机构"], "渠道", "发布并及时更新"⟩
theorem rule_45549668c7df_23 (e : Evidence) :
    review check_45549668c7df_23 e = .listed ↔ matched check_45549668c7df_23 e :=
  listed_iff check_45549668c7df_23 e
example : tests check_45549668c7df_23 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第四十六条（节选）　（五）鼓励符合条件的企业通过境内外资本市场上市、发行债券等方式，扩大融资规模；
列明手段与对应事项核对
-/
def check_45549668c7df_46 : Rule :=
  ⟨"（五）鼓励符合条件的企业通过", ["境内外资本市场上市", "发行债券"], "方式", "扩大融资规模"⟩
theorem rule_45549668c7df_46 (e : Evidence) :
    review check_45549668c7df_46 e = .listed ↔ matched check_45549668c7df_46 e :=
  listed_iff check_45549668c7df_46 e
example : tests check_45549668c7df_46 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文节选
第三条（节选）　巡游出租汽车是指可在道路上巡游揽客、站点候客或者通过电召、网络等方式预约揽客，
列明手段与对应事项核对
-/
def check_b03e8c085231_3 : Rule :=
  ⟨"巡游出租汽车是指可在道路上巡游揽客、站点候客或者通过", ["电召", "网络"], "方式", "预约揽客"⟩
theorem rule_b03e8c085231_3 (e : Evidence) :
    review check_b03e8c085231_3 e = .listed ↔ matched check_b03e8c085231_3 e :=
  listed_iff check_b03e8c085231_3 e
example : tests check_b03e8c085231_3 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《长春市残疾人保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f680a936dd
原文节选
第五条（节选）　市、县（市)区人民政府应当通过政府补贴、政府购买服务等形式，培育、扶持面向残疾人服务的社会组织。
办理要求中的列举方式核对
-/
def check_173809891173_5 : Rule :=
  ⟨"市、县（市)区人民政府应当通过", ["政府补贴", "政府购买服务"], "形式", "培育、扶持面向残疾人服务的社会组织"⟩
theorem rule_173809891173_5 (e : Evidence) :
    review check_173809891173_5 e = .listed ↔ matched check_173809891173_5 e :=
  listed_iff check_173809891173_5 e
example : tests check_173809891173_5 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《长春高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814342154d1
原文节选
第二十八条（节选）　鼓励设立中小企业创业资金，采用配套资金拨款、股权投资等方式，支持高新区中小企业从事技术创新的创业活动。
列明手段与对应事项核对
-/
def check_4604e8b75234_28 : Rule :=
  ⟨"鼓励设立中小企业创业资金，采用", ["配套资金拨款", "股权投资"], "方式", "支持高新区中小企业从事技术创新的创业活动"⟩
theorem rule_4604e8b75234_28 (e : Evidence) :
    review check_4604e8b75234_28 e = .listed ↔ matched check_4604e8b75234_28 e :=
  listed_iff check_4604e8b75234_28 e
example : tests check_4604e8b75234_28 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
