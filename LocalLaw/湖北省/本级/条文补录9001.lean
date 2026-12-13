import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《湖北省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cba12317ed1
原文节选
第三十九条（节选）　公共图书馆应当通过开展阅读指导、读书交流、演讲诵读、图书互换共享、在线阅读推广等活动，打造具有地方特色的阅读品牌，
办理要求中的列举方式核对
-/
def check_50741d75a530_39 : Rule :=
  ⟨"公共图书馆应当通过", ["开展阅读指导", "读书交流", "演讲诵读", "图书互换共享", "在线阅读推广"], "活动", "打造具有地方特色的阅读品牌"⟩
theorem rule_50741d75a530_39 (e : Evidence) :
    review check_50741d75a530_39 e = .listed ↔ matched check_50741d75a530_39 e :=
  listed_iff check_50741d75a530_39 e
example : tests check_50741d75a530_39 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《湖北省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cf4e96b0dd3
原文节选
第三十五条（节选）　鼓励通过慈善捐赠、设立公益基金等方式拓宽公共法律服务资金筹集渠道，
列明手段与对应事项核对
-/
def check_bd33d7233293_35 : Rule :=
  ⟨"鼓励通过", ["慈善捐赠", "设立公益基金"], "方式", "拓宽公共法律服务资金筹集渠道"⟩
theorem rule_bd33d7233293_35 (e : Evidence) :
    review check_bd33d7233293_35 e = .listed ↔ matched check_bd33d7233293_35 e :=
  listed_iff check_bd33d7233293_35 e
example : tests check_bd33d7233293_35 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文节选
第六十五条（节选）　鼓励金融机构通过银行贷款、融资担保、融资租赁、信托计划等方式，加大对养老服务机构及相关企业的金融支持。
列明手段与对应事项核对
-/
def check_1fe3565e0c3c_65 : Rule :=
  ⟨"鼓励金融机构通过", ["银行贷款", "融资担保", "融资租赁", "信托计划"], "方式", "加大对养老服务机构及相关企业的金融支持"⟩
theorem rule_1fe3565e0c3c_65 (e : Evidence) :
    review check_1fe3565e0c3c_65 e = .listed ↔ matched check_1fe3565e0c3c_65 e :=
  listed_iff check_1fe3565e0c3c_65 e
example : tests check_1fe3565e0c3c_65 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《湖北省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b95c1857bfd
原文节选
第五十一条（节选）　人大常委会通过听取和审议专项工作报告、执法检查、专题询问、专题调研等方式，依法对其任命的国家机关工作人员履职情况进行监督。
列明手段与对应事项核对
-/
def check_6d0701d9bc1f_51 : Rule :=
  ⟨"人大常委会通过", ["听取和审议专项工作报告", "执法检查", "专题询问", "专题调研"], "方式", "依法对其任命的国家机关工作人员履职情况进行监督"⟩
theorem rule_6d0701d9bc1f_51 (e : Evidence) :
    review check_6d0701d9bc1f_51 e = .listed ↔ matched check_6d0701d9bc1f_51 e :=
  listed_iff check_6d0701d9bc1f_51 e
example : tests check_6d0701d9bc1f_51 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《湖北省英雄烈士保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196149d1db15475
原文节选
第二十条（节选）　（四）以刻划、涂鸦、踩踏等方式破坏、污损英雄烈士纪念设施；
列明手段与对应事项核对
-/
def check_ebb28f10c8a3_20 : Rule :=
  ⟨"（四）以", ["刻划", "涂鸦", "踩踏"], "方式", "破坏、污损英雄烈士纪念设施"⟩
theorem rule_ebb28f10c8a3_20 (e : Evidence) :
    review check_ebb28f10c8a3_20 e = .listed ↔ matched check_ebb28f10c8a3_20 e :=
  listed_iff check_ebb28f10c8a3_20 e
example : tests check_ebb28f10c8a3_20 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《湖北省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019614a170082641
原文节选
第三十七条（节选）　人力资源和社会保障行政部门通过劳动用工管理、劳动保障年检、日常巡视监察、执法检查等方式，督促用人单位实施集体合同制度。
列明手段与对应事项核对
-/
def check_a22c73038ed0_37 : Rule :=
  ⟨"人力资源和社会保障行政部门通过", ["劳动用工管理", "劳动保障年检", "日常巡视监察", "执法检查"], "方式", "督促用人单位实施集体合同制度"⟩
theorem rule_a22c73038ed0_37 (e : Evidence) :
    review check_a22c73038ed0_37 e = .listed ↔ matched check_a22c73038ed0_37 e :=
  listed_iff check_a22c73038ed0_37 e
example : tests check_a22c73038ed0_37 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
