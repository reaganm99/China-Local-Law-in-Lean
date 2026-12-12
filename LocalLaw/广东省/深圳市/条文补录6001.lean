import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《深圳市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e70a70262f
原文节选
第八条（节选）　代表提出建议、批评和意见，应当填写专用表格并签名，同时附电子文档；
同案两步履行核对
-/
def check_abd9cb42a643_8 : Rule :=
  ⟨"代表提出建议、批评和意见，应当", "填写专用表格并签名", "同时", "附电子文档", .must⟩
theorem rule_abd9cb42a643_8 (e : Evidence) :
    review check_abd9cb42a643_8 e = .met ↔ complete check_abd9cb42a643_8 e :=
  met_iff check_abd9cb42a643_8 e
example : tests check_abd9cb42a643_8 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《深圳市员工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9
原文节选
第六条（节选）　工资应当以货币形式支付，不得以实物等非货币形式支付。
同案履行及禁止核对
-/
def check_6ddc9235b69d_6 : Rule :=
  ⟨"工资应当", "以货币形式支付", "不得", "以实物等非货币形式支付", .mustNot⟩
theorem rule_6ddc9235b69d_6 (e : Evidence) :
    review check_6ddc9235b69d_6 e = .met ↔ complete check_6ddc9235b69d_6 e :=
  met_iff check_6ddc9235b69d_6 e
example : tests check_6ddc9235b69d_6 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《深圳市市、区人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741f50ce436c7c
原文节选
第二十二条（节选）　人民政府、人民法院或者人民检察院应当在规定的期限内对审议意见以及执法检查报告中提出的问题进行研究处理，并将研究处理情况由其办事机构送交有关专门委员会或者工作机构征求意见后三个月内向本级人大常委会提出报告。
同案两步履行核对
-/
def check_8fc50242d53c_22 : Rule :=
  ⟨"人民政府、人民法院或者人民检察院应当", "在规定的期限内对审议意见以及执法检查报告中提出的问题进行研究处理", "并", "将研究处理情况由其办事机构送交有关专门委员会或者工作机构征求意见后三个月内向本级人大常委会提出报告", .must⟩
theorem rule_8fc50242d53c_22 (e : Evidence) :
    review check_8fc50242d53c_22 e = .met ↔ complete check_8fc50242d53c_22 e :=
  met_iff check_8fc50242d53c_22 e
example : tests check_8fc50242d53c_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文节选
第四十七条（节选）　从事建设活动的注册建筑师、注册结构工程师、注册建造师、注册监理工程师、注册造价工程师、其他勘察类工程师等注册执业人员，应当依法取得相应的执业资格并注册，并在规定的范围内执业。
同案两步履行核对
-/
def check_0fff5969e256_47 : Rule :=
  ⟨"从事建设活动的注册建筑师、注册结构工程师、注册建造师、注册监理工程师、注册造价工程师、其他勘察类工程师等注册执业人员，应当", "依法取得相应的执业资格并注册", "并", "在规定的范围内执业", .must⟩
theorem rule_0fff5969e256_47 (e : Evidence) :
    review check_0fff5969e256_47 e = .met ↔ complete check_0fff5969e256_47 e :=
  met_iff check_0fff5969e256_47 e
example : tests check_0fff5969e256_47 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文节选
第八条（节选）　从事海上载客旅游、观光、娱乐等活动的休闲船舶（以下简称休闲船舶），应当取得船舶检验机构核发的准予载客的船舶检验证书，并按照规定配备相应的通信、救生、消防设备以及合格的船员。
同案两步履行核对
-/
def check_160e86615b3c_8 : Rule :=
  ⟨"从事海上载客旅游、观光、娱乐等活动的休闲船舶（以下简称休闲船舶），应当", "取得船舶检验机构核发的准予载客的船舶检验证书", "并", "按照规定配备相应的通信、救生、消防设备以及合格的船员", .must⟩
theorem rule_160e86615b3c_8 (e : Evidence) :
    review check_160e86615b3c_8 e = .met ↔ complete check_160e86615b3c_8 e :=
  met_iff check_160e86615b3c_8 e
example : tests check_160e86615b3c_8 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文节选
第十六条（节选）　船舶装载货物、集装箱，应当符合配载、系固、稳性、载重线的要求，不得超载航行。
同案履行及禁止核对
-/
def check_160e86615b3c_16 : Rule :=
  ⟨"船舶装载货物、集装箱，应当", "符合配载、系固、稳性、载重线的要求", "不得", "超载航行", .mustNot⟩
theorem rule_160e86615b3c_16 (e : Evidence) :
    review check_160e86615b3c_16 e = .met ↔ complete check_160e86615b3c_16 e :=
  met_iff check_160e86615b3c_16 e
example : tests check_160e86615b3c_16 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《深圳市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7b47f16ad
原文节选
第十二条（节选）　价格鉴证人在价格鉴证工作中，应当遵守有关法律法规、执业规则和职业道德，保障价格鉴证结果的客观、公正、及时。
并列行动分别核对
-/
def check_ea2de79a9e9e_12 : Rule :=
  ⟨"价格鉴证人在价格鉴证工作中，应当", "遵守有关法律法规、执业规则和职业道德", "", "保障价格鉴证结果的客观、公正、及时", .must⟩
theorem rule_ea2de79a9e9e_12 (e : Evidence) :
    review check_ea2de79a9e9e_12 e = .met ↔ complete check_ea2de79a9e9e_12 e :=
  met_iff check_ea2de79a9e9e_12 e
example : tests check_ea2de79a9e9e_12 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《深圳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cce5fc526e4
原文节选
第三十二条（节选）　生产后的尾水应当回收利用，不得直接排放。
同案履行及禁止核对
-/
def check_cbe905faf8ac_32 : Rule :=
  ⟨"生产后的尾水应当", "回收利用", "不得", "直接排放", .mustNot⟩
theorem rule_cbe905faf8ac_32 (e : Evidence) :
    review check_cbe905faf8ac_32 e = .met ↔ complete check_cbe905faf8ac_32 e :=
  met_iff check_cbe905faf8ac_32 e
example : tests check_cbe905faf8ac_32 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
