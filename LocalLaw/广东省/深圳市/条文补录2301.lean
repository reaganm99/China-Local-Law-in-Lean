import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《深圳市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e70a70262f
原文节选
第二条（节选）　承办单位应当履行法定职责，认真研究办理代表提出的建议、批评和意见，并答复代表。
并列行为核对
-/
def check_abd9cb42a643_2 : Rule := ⟨"承办单位", "履行法定职责，认真研究办理代表提出的建议、批评和意见", .none, "答复代表"⟩
theorem rule_abd9cb42a643_2 (e : Evidence) :
    review check_abd9cb42a643_2 e = .met ↔ fulfilled check_abd9cb42a643_2 e :=
  met_iff check_abd9cb42a643_2 e
example : tests check_abd9cb42a643_2 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《深圳市人民代表大会常务委员会听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5484e2451
原文节选
第二十三条（节选）　陈述人陈述事实前，应当公开声明，保证其所陈述事实的真实性，并在其声明书上签名。
并列行为核对
-/
def check_4c4d338f2d56_23 : Rule := ⟨"陈述人陈述事实前，", "公开声明，保证其所陈述事实的真实性", .none, "在其声明书上签名"⟩
theorem rule_4c4d338f2d56_23 (e : Evidence) :
    review check_4c4d338f2d56_23 e = .met ↔ fulfilled check_4c4d338f2d56_23 e :=
  met_iff check_4c4d338f2d56_23 e
example : tests check_4c4d338f2d56_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《深圳市人民代表大会常务委员会听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5484e2451
原文节选
第三十五条（节选）　听证会结束后，主持人和其他听证人应当进行合议，制作合议记录，并在合议记录上签名。
并列行为核对
-/
def check_4c4d338f2d56_35 : Rule := ⟨"听证会结束后，主持人和其他听证人", "进行合议，制作合议记录", .none, "在合议记录上签名"⟩
theorem rule_4c4d338f2d56_35 (e : Evidence) :
    review check_4c4d338f2d56_35 e = .met ↔ fulfilled check_4c4d338f2d56_35 e :=
  met_iff check_4c4d338f2d56_35 e
example : tests check_4c4d338f2d56_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《深圳市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e
原文节选
第十七条（节选）　市主管部门应当根据本市社会经济发展状况、物价变动情况和住房保障水平，对保障性住房的租金和销售价格适时进行调整，经市房屋和物业管理委员会审定并报市人民政府批准后公布执行。
并列行为核对
-/
def check_7257f4aa1490_17 : Rule := ⟨"市主管部门", "根据本市社会经济发展状况、物价变动情况和住房保障水平，对保障性住房的租金和销售价格适时进行调整，经市房屋和物业管理委员会审定", .none, "报市人民政府批准后公布执行"⟩
theorem rule_7257f4aa1490_17 (e : Evidence) :
    review check_7257f4aa1490_17 e = .met ↔ fulfilled check_7257f4aa1490_17 e :=
  met_iff check_7257f4aa1490_17 e
example : tests check_7257f4aa1490_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《深圳市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e
原文节选
第十八条（节选）　保障性住房的销售价格应当低于同期同区域同类型普通商品住房市场均价并保持合理差价。
并列行为核对
-/
def check_7257f4aa1490_18 : Rule := ⟨"保障性住房的销售价格", "低于同期同区域同类型普通商品住房市场均价", .none, "保持合理差价"⟩
theorem rule_7257f4aa1490_18 (e : Evidence) :
    review check_7257f4aa1490_18 e = .met ↔ fulfilled check_7257f4aa1490_18 e :=
  met_iff check_7257f4aa1490_18 e
example : tests check_7257f4aa1490_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《深圳市公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37
原文节选
第二十三条（节选）　经营者应当按照授权书的规定和特许经营协议的约定依法履行经营义务，并接受监管部门的监管。
并列行为核对
-/
def check_0549520b35d8_23 : Rule := ⟨"经营者", "按照授权书的规定和特许经营协议的约定依法履行经营义务", .none, "接受监管部门的监管"⟩
theorem rule_0549520b35d8_23 (e : Evidence) :
    review check_0549520b35d8_23 e = .met ↔ fulfilled check_0549520b35d8_23 e :=
  met_iff check_0549520b35d8_23 e
example : tests check_0549520b35d8_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《深圳市公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37
原文节选
第三十一条（节选）　公用设施的建设、改造和维护以及场站设置和管线建设、改造等应当服从市规划部门的总体安排，并遵守相关道路和绿化管理法律、法规。
并列行为核对
-/
def check_0549520b35d8_31 : Rule := ⟨"公用设施的建设、改造和维护以及场站设置和管线建设、改造等", "服从市规划部门的总体安排", .none, "遵守相关道路和绿化管理法律、法规"⟩
theorem rule_0549520b35d8_31 (e : Evidence) :
    review check_0549520b35d8_31 e = .met ↔ fulfilled check_0549520b35d8_31 e :=
  met_iff check_0549520b35d8_31 e
example : tests check_0549520b35d8_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第十七条（节选）　立法规划和立法计划应当向社会公布，并抄送广东省人民代表大会常务委员会法制工作机构。
并列行为核对
-/
def check_eed50226ea34_17 : Rule := ⟨"立法规划和立法计划", "向社会公布", .none, "抄送广东省人民代表大会常务委员会法制工作机构"⟩
theorem rule_eed50226ea34_17 (e : Evidence) :
    review check_eed50226ea34_17 e = .met ↔ fulfilled check_eed50226ea34_17 e :=
  met_iff check_eed50226ea34_17 e
example : tests check_eed50226ea34_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第五十一条（节选）　听证情况应当向常务委员会报告并向社会公开。
并列公开核对
-/
def check_eed50226ea34_51 : Rule := ⟨"听证情况", "向常务委员会报告", .audience "向社会", "公开"⟩
theorem rule_eed50226ea34_51 (e : Evidence) :
    review check_eed50226ea34_51 e = .met ↔ fulfilled check_eed50226ea34_51 e :=
  met_iff check_eed50226ea34_51 e
example : tests check_eed50226ea34_51 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第八十一条（节选）　评估情况应当向常务委员会报告并向社会公开。
并列公开核对
-/
def check_eed50226ea34_81 : Rule := ⟨"评估情况", "向常务委员会报告", .audience "向社会", "公开"⟩
theorem rule_eed50226ea34_81 (e : Evidence) :
    review check_eed50226ea34_81 e = .met ↔ fulfilled check_eed50226ea34_81 e :=
  met_iff check_eed50226ea34_81 e
example : tests check_eed50226ea34_81 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
原文节选
第四十六条（节选）　发生安全事故的，应当优先组织营救和救治受害人员，疏散、撤离并妥善安置受到威胁的人员。
并列行为核对
-/
def check_622b7411ad0a_46 : Rule := ⟨"发生安全事故的，", "优先组织营救和救治受害人员，疏散、撤离", .none, "妥善安置受到威胁的人员"⟩
theorem rule_622b7411ad0a_46 (e : Evidence) :
    review check_622b7411ad0a_46 e = .met ↔ fulfilled check_622b7411ad0a_46 e :=
  met_iff check_622b7411ad0a_46 e
example : tests check_622b7411ad0a_46 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文节选
第六十六条（节选）　鉴定结论应当客观真实，并报有关部门备案。
并列行为核对
-/
def check_0fff5969e256_66 : Rule := ⟨"鉴定结论", "客观真实", .none, "报有关部门备案"⟩
theorem rule_0fff5969e256_66 (e : Evidence) :
    review check_0fff5969e256_66 e = .met ↔ fulfilled check_0fff5969e256_66 e :=
  met_iff check_0fff5969e256_66 e
example : tests check_0fff5969e256_66 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文节选
第五条（节选）　船舶、设施应当取得船舶检验机构核发的检验证书，并依法进行登记。
并列依据核对
-/
def check_160e86615b3c_5 : Rule := ⟨"船舶、设施", "取得船舶检验机构核发的检验证书", .legalBasis "依法", "进行登记"⟩
theorem rule_160e86615b3c_5 (e : Evidence) :
    review check_160e86615b3c_5 e = .met ↔ fulfilled check_160e86615b3c_5 e :=
  met_iff check_160e86615b3c_5 e
example : tests check_160e86615b3c_5 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文节选
第十条（节选）　船舶应当在核定的航区内航行，并遵守海事部门公布的航行规定。
并列行为核对
-/
def check_160e86615b3c_10 : Rule := ⟨"船舶", "在核定的航区内航行", .none, "遵守海事部门公布的航行规定"⟩
theorem rule_160e86615b3c_10 (e : Evidence) :
    review check_160e86615b3c_10 e = .met ↔ fulfilled check_160e86615b3c_10 e :=
  met_iff check_160e86615b3c_10 e
example : tests check_160e86615b3c_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《深圳市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7b47f16ad
原文节选
第十八条（节选）　委托机关委托价格鉴证机构进行价格鉴证，应当提交书面委托书，并提供涉案物品及价格鉴证所需资料。
并列行为核对
-/
def check_ea2de79a9e9e_18 : Rule := ⟨"委托机关委托价格鉴证机构进行价格鉴证，", "提交书面委托书", .none, "提供涉案物品及价格鉴证所需资料"⟩
theorem rule_ea2de79a9e9e_18 (e : Evidence) :
    review check_ea2de79a9e9e_18 e = .met ↔ fulfilled check_ea2de79a9e9e_18 e :=
  met_iff check_ea2de79a9e9e_18 e
example : tests check_ea2de79a9e9e_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《深圳市食用农产品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cd015484ea5
原文节选
第十六条（节选）　对已经售出的不合格农产品，销售者应当公告收回，并予以销毁。
并列行为核对
-/
def check_cff8faa8eba1_16 : Rule := ⟨"对已经售出的不合格农产品，销售者", "公告收回", .none, "予以销毁"⟩
theorem rule_cff8faa8eba1_16 (e : Evidence) :
    review check_cff8faa8eba1_16 e = .met ↔ fulfilled check_cff8faa8eba1_16 e :=
  met_iff check_cff8faa8eba1_16 e
example : tests check_cff8faa8eba1_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
