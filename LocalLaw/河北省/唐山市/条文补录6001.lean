import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《唐山市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024ec4d71788
原文节选
第三条（节选）　城市市容和环境卫生管理工作应当遵循以人为本、生态优先、系统治理、长效管理的理念，实行统一领导、分区负责、专业人员管理与群众管理相结合的原则。
并列行动分别核对
-/
def check_2c9bd2872cb0_3 : Rule :=
  ⟨"城市市容和环境卫生管理工作应当", "遵循以人为本、生态优先、系统治理、长效管理的理念", "", "实行统一领导、分区负责、专业人员管理与群众管理相结合的原则", .must⟩
theorem rule_2c9bd2872cb0_3 (e : Evidence) :
    review check_2c9bd2872cb0_3 e = .met ↔ complete check_2c9bd2872cb0_3 e :=
  met_iff check_2c9bd2872cb0_3 e
example : tests check_2c9bd2872cb0_3 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
原文节选
第四十八条（节选）　房地产主管部门依法对中介服务机构和个体工商户进行监督检查，中介服务机构和个体工商户及其从业人员应当予以配合，并按照检查要求提供所需的资料。
同案两步履行核对
-/
def check_988c0010ec3c_48 : Rule :=
  ⟨"房地产主管部门依法对中介服务机构和个体工商户进行监督检查，中介服务机构和个体工商户及其从业人员应当", "予以配合", "并", "按照检查要求提供所需的资料", .must⟩
theorem rule_988c0010ec3c_48 (e : Evidence) :
    review check_988c0010ec3c_48 e = .met ↔ complete check_988c0010ec3c_48 e :=
  met_iff check_988c0010ec3c_48 e
example : tests check_988c0010ec3c_48 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《唐山市消防车通道管理规定》
https://flk.npc.gov.cn/detail?id=ff808181915044450191691f07ce304b
原文节选
第八条（节选）　消防车通道出入口采用封闭式管理的，在火灾扑救和应急救援时，应当能够立即打开，不得影响消防车通行。
同案履行及禁止核对
-/
def check_aabb976844c2_8 : Rule :=
  ⟨"消防车通道出入口采用封闭式管理的，在火灾扑救和应急救援时，应当", "能够立即打开", "不得", "影响消防车通行", .mustNot⟩
theorem rule_aabb976844c2_8 (e : Evidence) :
    review check_aabb976844c2_8 e = .met ↔ complete check_aabb976844c2_8 e :=
  met_iff check_aabb976844c2_8 e
example : tests check_aabb976844c2_8 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《唐山市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763f26d15d3d
原文节选
第九条（节选）　为排放污染物的企业事业单位和其他生产经营者提供生产经营场所的出租人，应当配合负有生态环境保护监督管理职责的部门对出租场所开展执法检查，如实提供承租人有关情况。
并列行动分别核对
-/
def check_f9474c35c808_9 : Rule :=
  ⟨"为排放污染物的企业事业单位和其他生产经营者提供生产经营场所的出租人，应当", "配合负有生态环境保护监督管理职责的部门对出租场所开展执法检查", "", "如实提供承租人有关情况", .must⟩
theorem rule_f9474c35c808_9 (e : Evidence) :
    review check_f9474c35c808_9 e = .met ↔ complete check_f9474c35c808_9 e :=
  met_iff check_f9474c35c808_9 e
example : tests check_f9474c35c808_9 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《唐山市社会信用建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca51f37746b74
原文节选
第四十九条（节选）　在社会信用信息披露期限内，信用主体向社会信用信息提供主体申请撤销公示其表彰奖励、志愿服务、慈善捐赠、见义勇为等信息的，应当撤销公示，不得进行披露。
同案履行及禁止核对
-/
def check_a34b40b41280_49 : Rule :=
  ⟨"在社会信用信息披露期限内，信用主体向社会信用信息提供主体申请撤销公示其表彰奖励、志愿服务、慈善捐赠、见义勇为等信息的，应当", "撤销公示", "不得", "进行披露", .mustNot⟩
theorem rule_a34b40b41280_49 (e : Evidence) :
    review check_a34b40b41280_49 e = .met ↔ complete check_a34b40b41280_49 e :=
  met_iff check_a34b40b41280_49 e
example : tests check_a34b40b41280_49 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
