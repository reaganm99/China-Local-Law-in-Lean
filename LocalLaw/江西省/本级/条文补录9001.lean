import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《江西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac73a9f2496
原文节选
第六条（节选）　加强农业技术推广工作，鼓励和支持社会各界的科技人员到农村开展农业技术推广服务活动，通过试验、示范、培训及咨询服务等形式，把先进、适用的农业技术应用于农业生产。
列明手段与对应事项核对
-/
def check_496b06ea21d0_6 : Rule :=
  ⟨"加强农业技术推广工作，鼓励和支持社会各界的科技人员到农村开展农业技术推广服务活动，通过", ["试验", "示范", "培训及咨询服务"], "形式", "把先进、适用的农业技术应用于农业生产"⟩
theorem rule_496b06ea21d0_6 (e : Evidence) :
    review check_496b06ea21d0_6 e = .listed ↔ matched check_496b06ea21d0_6 e :=
  listed_iff check_496b06ea21d0_6 e
example : tests check_496b06ea21d0_6 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《江西省县级以上地方各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176adbb98f73947
原文节选
第三十七条（节选）　本级人民政府办公厅（室）可以通过听取专题汇报、督查调研、专项督办、参加办理调研活动、总结交流经验等形式，加强对政府有关部门承办的代表建议、批评和意见办理工作的指导、督促和检查。
可选手段及所属事项核对
-/
def check_69e05ddb7c53_37 : Rule :=
  ⟨"本级人民政府办公厅（室）可以通过", ["听取专题汇报", "督查调研", "专项督办", "参加办理调研活动", "总结交流经验"], "形式", "加强对政府有关部门承办的代表建议、批评和意见办理工作的指导、督促和检查"⟩
theorem rule_69e05ddb7c53_37 (e : Evidence) :
    review check_69e05ddb7c53_37 e = .listed ↔ matched check_69e05ddb7c53_37 e :=
  listed_iff check_69e05ddb7c53_37 e
example : tests check_69e05ddb7c53_37 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文节选
第十一条（节选）　常务委员会可以委托本级人民代表大会有关专门委员会或者常务委员会办事机构、有关工作机构采取公开征集意见、召开座谈会等方式，征求对监督议题的意见和建议。
列明手段与对应事项核对
-/
def check_269aa5382a83_11 : Rule :=
  ⟨"常务委员会可以委托本级人民代表大会有关专门委员会或者常务委员会办事机构、有关工作机构采取", ["公开征集意见", "召开座谈会"], "方式", "征求对监督议题的意见和建议"⟩
theorem rule_269aa5382a83_11 (e : Evidence) :
    review check_269aa5382a83_11 e = .listed ↔ matched check_269aa5382a83_11 e :=
  listed_iff check_269aa5382a83_11 e
example : tests check_269aa5382a83_11 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《江西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4d239ac13c5
原文节选
第十六条（节选）　旅游资源可以通过委托、租赁、合作、入股等方式，进行统一开发，
可选手段及所属事项核对
-/
def check_d2e73a7c2a80_16 : Rule :=
  ⟨"旅游资源可以通过", ["委托", "租赁", "合作", "入股"], "方式", "进行统一开发"⟩
theorem rule_d2e73a7c2a80_16 (e : Evidence) :
    review check_d2e73a7c2a80_16 e = .listed ↔ matched check_d2e73a7c2a80_16 e :=
  listed_iff check_d2e73a7c2a80_16 e
example : tests check_d2e73a7c2a80_16 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第七十八条（节选）　省人民代表大会常务委员会加强立法宣传工作，通过组织召开新闻发布会、贯彻实施座谈会等形式，全面、及时、准确地发布立法信息、介绍立法情况、回应社会关切，
列明手段与对应事项核对
-/
def check_797d3d25c0f4_78 : Rule :=
  ⟨"省人民代表大会常务委员会加强立法宣传工作，通过", ["组织召开新闻发布会", "贯彻实施座谈会"], "形式", "全面、及时、准确地发布立法信息、介绍立法情况、回应社会关切"⟩
theorem rule_797d3d25c0f4_78 (e : Evidence) :
    review check_797d3d25c0f4_78 e = .listed ↔ matched check_797d3d25c0f4_78 e :=
  listed_iff check_797d3d25c0f4_78 e
example : tests check_797d3d25c0f4_78 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
