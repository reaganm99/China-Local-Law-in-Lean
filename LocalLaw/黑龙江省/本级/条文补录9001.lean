import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《中国（黑龙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6050efd54c5d
原文节选
第三十九条（节选）　自贸试验区应当利用同其他国家地方政府国际友城、定期会晤等交流机制，依托国际展会、国家级展会、本省重要展会和论坛等平台，深化对外经贸合作。
列明手段与对应事项核对
-/
def check_113d7b3ae463_39 : Rule :=
  ⟨"自贸试验区应当利用同其他国家地方政府国际友城、定期会晤等交流机制，依托", ["国际展会", "国家级展会", "本省重要展会和论坛"], "平台", "深化对外经贸合作"⟩
theorem rule_113d7b3ae463_39 (e : Evidence) :
    review check_113d7b3ae463_39 e = .listed ↔ matched check_113d7b3ae463_39 e :=
  listed_iff check_113d7b3ae463_39 e
example : tests check_113d7b3ae463_39 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第十七条（节选）　（四）通过风险投资、股权投资、设立创业投资引导基金等方式，支持企业技术创新和创新型企业设立；
列明手段与对应事项核对
-/
def check_f25e31399f35_17 : Rule :=
  ⟨"（四）通过", ["风险投资", "股权投资", "设立创业投资引导基金"], "方式", "支持企业技术创新和创新型企业设立"⟩
theorem rule_f25e31399f35_17 (e : Evidence) :
    review check_f25e31399f35_17 e = .listed ↔ matched check_f25e31399f35_17 e :=
  listed_iff check_f25e31399f35_17 e
example : tests check_f25e31399f35_17 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《黑龙江省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b2666b237d1d
原文节选
第三十七条（节选）　各级人民政府应当扶持和促进哲学社会科学普及关联产业发展，可以采取政府购买、项目补贴、奖励等方式支持企事业单位、社会组织和个人参与哲学社会科学普及活动。
可选手段及所属事项核对
-/
def check_0f36afe8b8b3_37 : Rule :=
  ⟨"各级人民政府应当扶持和促进哲学社会科学普及关联产业发展，可以采取", ["政府购买", "项目补贴", "奖励"], "方式", "支持企事业单位、社会组织和个人参与哲学社会科学普及活动"⟩
theorem rule_0f36afe8b8b3_37 (e : Evidence) :
    review check_0f36afe8b8b3_37 e = .listed ↔ matched check_0f36afe8b8b3_37 e :=
  listed_iff check_0f36afe8b8b3_37 e
example : tests check_0f36afe8b8b3_37 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《黑龙江省文明单位建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d668ee8101e
原文节选
第九条（节选）　通过改革发展的伟大成就展示、重大历史事件纪念活动、中华民族传统节庆等形式增强职工对国家和民族的认同感、归属感和自豪感。
列明手段与对应事项核对
-/
def check_199f3cada03f_9 : Rule :=
  ⟨"通过", ["改革发展的伟大成就展示", "重大历史事件纪念活动", "中华民族传统节庆"], "形式", "增强职工对国家和民族的认同感、归属感和自豪感"⟩
theorem rule_199f3cada03f_9 (e : Evidence) :
    review check_199f3cada03f_9 e = .listed ↔ matched check_199f3cada03f_9 e :=
  listed_iff check_199f3cada03f_9 e
example : tests check_199f3cada03f_9 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《黑龙江省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3ca6d312754
原文节选
第三条（节选）　非公共信用信息是指信用服务机构及其他企事业单位、社会组织等非公共信用信息采集单位，在提供服务、生产经营活动或者行业自律管理等活动中产生或者获取的社会信用信息，以及信用主体以声明、自愿注册、自主申报、社会承诺等形式提供的自身社会信用信息。
列明手段与对应事项核对
-/
def check_2d20dc786b57_3 : Rule :=
  ⟨"非公共信用信息是指信用服务机构及其他企事业单位、社会组织等非公共信用信息采集单位，在提供服务、生产经营活动或者行业自律管理等活动中产生或者获取的社会信用信息，以及信用主体以", ["声明", "自愿注册", "自主申报", "社会承诺"], "形式", "提供的自身社会信用信息"⟩
theorem rule_2d20dc786b57_3 (e : Evidence) :
    review check_2d20dc786b57_3 e = .listed ↔ matched check_2d20dc786b57_3 e :=
  listed_iff check_2d20dc786b57_3 e
example : tests check_2d20dc786b57_3 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
