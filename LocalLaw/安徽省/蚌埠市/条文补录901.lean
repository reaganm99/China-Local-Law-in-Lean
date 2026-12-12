import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《蚌埠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d510d01413
原文节选
第三条（节选）　市人民代表大会及其常务委员会可以对本行政区域内城乡建设与管理、环境保护、历史文化保护等方面的事项制定法规。
主体许可行为
-/
def check_8ec3d3110e81_3 : Rule := ⟨.may, none, some "市人民代表大会及其常务委员会", "对本行政区域内城乡建设与管理、环境保护、历史文化保护等方面的事项制定法规"⟩
theorem rule_8ec3d3110e81_3 (x : Request) :
    basis check_8ec3d3110e81_3 x = .allowed ↔ established check_8ec3d3110e81_3 x :=
  basis_iff check_8ec3d3110e81_3 x
example : tests check_8ec3d3110e81_3 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《蚌埠市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975223de4d316e
原文节选
第十四条（节选）　无公共收益或者公共收益不足的，县（区）人民政府可以给予补助。
条件许可行为
-/
def check_95f0f617c283_14 : Rule := ⟨.may, some "无公共收益或者公共收益不足的", some "县（区）人民政府", "给予补助"⟩
theorem rule_95f0f617c283_14 (x : Request) :
    basis check_95f0f617c283_14 x = .allowed ↔ established check_95f0f617c283_14 x :=
  basis_iff check_95f0f617c283_14 x
example : tests check_95f0f617c283_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《蚌埠市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975223de4d316e
原文节选
第二十九条（节选）　业主大会决定采取公开招投标方式选聘物业服务企业的，可以通过政府公共资源交易平台或者其他公开招投标的方式进行。
条件许可行为
-/
def check_95f0f617c283_29 : Rule := ⟨.may, some "业主大会决定采取公开招投标方式选聘物业服务企业的", none, "通过政府公共资源交易平台或者其他公开招投标的方式进行"⟩
theorem rule_95f0f617c283_29 (x : Request) :
    basis check_95f0f617c283_29 x = .allowed ↔ established check_95f0f617c283_29 x :=
  basis_iff check_95f0f617c283_29 x
example : tests check_95f0f617c283_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《蚌埠市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975223de4d316e
原文节选
第三十二条（节选）　业主违反约定逾期未支付物业费的，物业服务企业、业主委员会可以催告其限期支付；
条件许可行为
-/
def check_95f0f617c283_32 : Rule := ⟨.may, some "业主违反约定逾期未支付物业费的", some "物业服务企业、业主委员会", "催告其限期支付"⟩
theorem rule_95f0f617c283_32 (x : Request) :
    basis check_95f0f617c283_32 x = .allowed ↔ established check_95f0f617c283_32 x :=
  basis_iff check_95f0f617c283_32 x
example : tests check_95f0f617c283_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《蚌埠市医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853d88363a3d
原文节选
第二十条（节选）　任何单位和个人有权对医疗卫生机构、医疗废物集中处置单位和监督管理部门及其工作人员的违法行为进行举报、投诉、检举和控告。
主体权利行使
-/
def check_9a7985cd02ea_20 : Rule := ⟨.right, none, some "任何单位和个人", "对医疗卫生机构、医疗废物集中处置单位和监督管理部门及其工作人员的违法行为进行举报、投诉、检举和控告"⟩
theorem rule_9a7985cd02ea_20 (x : Request) :
    basis check_9a7985cd02ea_20 x = .entitled ↔ established check_9a7985cd02ea_20 x :=
  basis_iff check_9a7985cd02ea_20 x
example : tests check_9a7985cd02ea_20 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《蚌埠市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e9df981713
原文节选
第七条（节选）　投资、捐资、认建、认养的单位或者个人可以享有绿地、树木花草一定期限的冠名权；
主体许可行为
-/
def check_28538618fb8a_7 : Rule := ⟨.may, none, some "投资、捐资、认建、认养的单位或者个人", "享有绿地、树木花草一定期限的冠名权"⟩
theorem rule_28538618fb8a_7 (x : Request) :
    basis check_28538618fb8a_7 x = .allowed ↔ established check_28538618fb8a_7 x :=
  basis_iff check_28538618fb8a_7 x
example : tests check_28538618fb8a_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《蚌埠市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4f01a72efe
原文节选
第二十二条（节选）　院前医疗急救人员因未能与急救呼叫人员取得联系且无法进入其住宅等现场开展急救的，可以立即请求公安机关、消防救援部门协助。
条件许可行为
-/
def check_58d3bbc0e1b1_22 : Rule := ⟨.may, some "院前医疗急救人员因未能与急救呼叫人员取得联系且无法进入其住宅等现场开展急救的", none, "立即请求公安机关、消防救援部门协助"⟩
theorem rule_58d3bbc0e1b1_22 (x : Request) :
    basis check_58d3bbc0e1b1_22 x = .allowed ↔ established check_58d3bbc0e1b1_22 x :=
  basis_iff check_58d3bbc0e1b1_22 x
example : tests check_58d3bbc0e1b1_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《蚌埠市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4f01a72efe
原文节选
第三十六条（节选）　有条件让行而不让行的，院前医疗急救机构可以将阻碍急救车辆通行的视频记录等资料及时交由公安机关依法处理。
条件许可行为
-/
def check_58d3bbc0e1b1_36 : Rule := ⟨.may, some "有条件让行而不让行的", some "院前医疗急救机构", "将阻碍急救车辆通行的视频记录等资料及时交由公安机关依法处理"⟩
theorem rule_58d3bbc0e1b1_36 (x : Request) :
    basis check_58d3bbc0e1b1_36 x = .allowed ↔ established check_58d3bbc0e1b1_36 x :=
  basis_iff check_58d3bbc0e1b1_36 x
example : tests check_58d3bbc0e1b1_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《蚌埠市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681bc14eb80258
原文节选
第九条（节选）　公民、法人和其他组织可以向市、县、区人民政府文化行政主管部门提出列入本级非物质文化遗产代表性项目名录的项目申请或者建议。
主体许可行为
-/
def check_c1217b4f2188_9 : Rule := ⟨.may, none, some "公民、法人和其他组织", "向市、县、区人民政府文化行政主管部门提出列入本级非物质文化遗产代表性项目名录的项目申请或者建议"⟩
theorem rule_c1217b4f2188_9 (x : Request) :
    basis check_c1217b4f2188_9 x = .allowed ↔ established check_c1217b4f2188_9 x :=
  basis_iff check_c1217b4f2188_9 x
example : tests check_c1217b4f2188_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
