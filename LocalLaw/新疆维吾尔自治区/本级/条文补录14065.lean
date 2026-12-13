import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f4b13302
原文节选
第十八条（节选）　继续教育基地应当如实向社会公示教育范围、收费项目和标准，保证教学质量，如实出具专业技术人员参加继续教育情况证明，并接受社会监督。
义务中的两项关联记录
-/
def check_57e0f1838940_18 : Rule :=
  ⟨"继续教育基地应当如实向社会公示教育范围、收费项目和标准，保证教学质量，如实出具专业技术人员参加继续教育情况证明，并接受社会监督。", .duty, "如实向社会公示教育范围、收费项目和标准，保证教学质量，如实出具专业技术人员参加继续教育情况证明", "接受社会监督"⟩
theorem rule_57e0f1838940_18 (e : Evidence)
    (hs : e.scope check_57e0f1838940_18.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_57e0f1838940_18 e = .both ↔
      e.recorded check_57e0f1838940_18.first = .yes ∧ e.recorded check_57e0f1838940_18.second = .yes :=
  complete_iff check_57e0f1838940_18 e hs hm
example : tests check_57e0f1838940_18 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区城镇生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14db1a8303e
原文节选
第二十九条（节选）　产生厨余垃圾的餐饮经营者，国家机关、学校、企业事业单位的集体食堂和其他生产经营者应当建立厨余垃圾管理台账，记录厨余垃圾的种类、数量、去向等情况，并交由具备相应资质条件的单位收集、运输和处理。
义务中的两项关联记录
-/
def check_75d4392dc205_29 : Rule :=
  ⟨"产生厨余垃圾的餐饮经营者，国家机关、学校、企业事业单位的集体食堂和其他生产经营者应当建立厨余垃圾管理台账，记录厨余垃圾的种类、数量、去向等情况，并交由具备相应资质条件的单位收集、运输和处理。", .duty, "建立厨余垃圾管理台账，记录厨余垃圾的种类、数量、去向等情况", "交由具备相应资质条件的单位收集、运输和处理"⟩
theorem rule_75d4392dc205_29 (e : Evidence)
    (hs : e.scope check_75d4392dc205_29.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_75d4392dc205_29 e = .both ↔
      e.recorded check_75d4392dc205_29.first = .yes ∧ e.recorded check_75d4392dc205_29.second = .yes :=
  complete_iff check_75d4392dc205_29 e hs hm
example : tests check_75d4392dc205_29 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第五十五条（节选）　宗教团体、宗教院校、宗教活动场所收藏的可移动文物，应当安排专人负责管理，并建立账目清晰、账物相符、分类科学、编目详明、查用方便的档案。
义务中的两项关联记录
-/
def check_bffa01816302_55 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所收藏的可移动文物，应当安排专人负责管理，并建立账目清晰、账物相符、分类科学、编目详明、查用方便的档案。", .duty, "安排专人负责管理", "建立账目清晰、账物相符、分类科学、编目详明、查用方便的档案"⟩
theorem rule_bffa01816302_55 (e : Evidence)
    (hs : e.scope check_bffa01816302_55.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_bffa01816302_55 e = .both ↔
      e.recorded check_bffa01816302_55.first = .yes ∧ e.recorded check_bffa01816302_55.second = .yes :=
  complete_iff check_bffa01816302_55 e hs hm
example : tests check_bffa01816302_55 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第六十八条（节选）　撤职案应当以书面形式提出，写明撤职的对象和理由，并提供有关的材料。
义务中的两项关联记录
-/
def check_6b08f83b555a_68 : Rule :=
  ⟨"撤职案应当以书面形式提出，写明撤职的对象和理由，并提供有关的材料。", .duty, "以书面形式提出，写明撤职的对象和理由", "提供有关的材料"⟩
theorem rule_6b08f83b555a_68 (e : Evidence)
    (hs : e.scope check_6b08f83b555a_68.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_6b08f83b555a_68 e = .both ↔
      e.recorded check_6b08f83b555a_68.first = .yes ∧ e.recorded check_6b08f83b555a_68.second = .yes :=
  complete_iff check_6b08f83b555a_68 e hs hm
example : tests check_6b08f83b555a_68 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d69de161c7
原文节选
第十六条（节选）　在国家和自治区确定的三、四类地区县以下学校任教的教师，在评聘教师专业技术职务时应当予以照顾，并按有关规定享受工资、生活补贴和岗位津贴等方面的优惠待遇。
义务中的两项关联记录
-/
def check_9ed8dc006024_16 : Rule :=
  ⟨"在国家和自治区确定的三、四类地区县以下学校任教的教师，在评聘教师专业技术职务时应当予以照顾，并按有关规定享受工资、生活补贴和岗位津贴等方面的优惠待遇。", .duty, "予以照顾", "按有关规定享受工资、生活补贴和岗位津贴等方面的优惠待遇"⟩
theorem rule_9ed8dc006024_16 (e : Evidence)
    (hs : e.scope check_9ed8dc006024_16.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_9ed8dc006024_16 e = .both ↔
      e.recorded check_9ed8dc006024_16.first = .yes ∧ e.recorded check_9ed8dc006024_16.second = .yes :=
  complete_iff check_9ed8dc006024_16 e hs hm
example : tests check_9ed8dc006024_16 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d861e5c937f5b
原文节选
第二十五条（节选）　超过质量保证期的应当复检，并标注复检日期。
义务中的两项关联记录
-/
def check_4d2536d2ddb1_25 : Rule :=
  ⟨"超过质量保证期的应当复检，并标注复检日期。", .duty, "复检", "标注复检日期"⟩
theorem rule_4d2536d2ddb1_25 (e : Evidence)
    (hs : e.scope check_4d2536d2ddb1_25.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_4d2536d2ddb1_25 e = .both ↔
      e.recorded check_4d2536d2ddb1_25.first = .yes ∧ e.recorded check_4d2536d2ddb1_25.second = .yes :=
  complete_iff check_4d2536d2ddb1_25 e hs hm
example : tests check_4d2536d2ddb1_25 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第三十五条（节选）　公共管理和服务机构应当对收集、产生的公共数据进行评估，科学合理确定开放类型，并定期更新。
义务中的两项关联记录
-/
def check_2f1dadf24251_35 : Rule :=
  ⟨"公共管理和服务机构应当对收集、产生的公共数据进行评估，科学合理确定开放类型，并定期更新。", .duty, "对收集、产生的公共数据进行评估，科学合理确定开放类型", "定期更新"⟩
theorem rule_2f1dadf24251_35 (e : Evidence)
    (hs : e.scope check_2f1dadf24251_35.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_2f1dadf24251_35 e = .both ↔
      e.recorded check_2f1dadf24251_35.first = .yes ∧ e.recorded check_2f1dadf24251_35.second = .yes :=
  complete_iff check_2f1dadf24251_35 e hs hm
example : tests check_2f1dadf24251_35 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第三十二条（节选）　快递企业接受网络销售、电视购物和邮购等经营者的委托提供快递服务的，应当与委托方签订安全保障协议，并于签订之日起十五日内报所在地邮政管理机构备案。
义务中的两项关联记录
-/
def check_2a37d639f7de_32 : Rule :=
  ⟨"快递企业接受网络销售、电视购物和邮购等经营者的委托提供快递服务的，应当与委托方签订安全保障协议，并于签订之日起十五日内报所在地邮政管理机构备案。", .duty, "与委托方签订安全保障协议", "于签订之日起十五日内报所在地邮政管理机构备案"⟩
theorem rule_2a37d639f7de_32 (e : Evidence)
    (hs : e.scope check_2a37d639f7de_32.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_2a37d639f7de_32 e = .both ↔
      e.recorded check_2a37d639f7de_32.first = .yes ∧ e.recorded check_2a37d639f7de_32.second = .yes :=
  complete_iff check_2a37d639f7de_32 e hs hm
example : tests check_2a37d639f7de_32 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《石河子经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716647002d96
原文节选
第七条（节选）　开发区管委会根据精简、高效的原则，可以设立与开发区发展相适应的行政管理机构，行使相应的管邮路职能，并接受上级有关部门的业务指导和监督。
选项中的两项关联记录
-/
def check_a07bc7351f03_7 : Rule :=
  ⟨"开发区管委会根据精简、高效的原则，可以设立与开发区发展相适应的行政管理机构，行使相应的管邮路职能，并接受上级有关部门的业务指导和监督。", .option, "设立与开发区发展相适应的行政管理机构，行使相应的管邮路职能", "接受上级有关部门的业务指导和监督"⟩
theorem rule_a07bc7351f03_7 (e : Evidence)
    (hs : e.scope check_a07bc7351f03_7.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_a07bc7351f03_7 e = .optionTaken ↔
      e.recorded check_a07bc7351f03_7.first = .yes ∧ e.recorded check_a07bc7351f03_7.second = .yes :=
  complete_iff check_a07bc7351f03_7 e hs hm
example : tests check_a07bc7351f03_7 =
    [.optionTaken, .partialOption, .partialOption, .notTaken, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
