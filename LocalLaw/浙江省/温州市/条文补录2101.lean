import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《温州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810919050f2
原文节选
第二十六条（节选）　专门委员会审议时，可以邀请提案人和其他专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_e2036c93dbaf_26 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人和其他专门委员会的成员列席会议，发表意见"⟩
theorem rule_e2036c93dbaf_26 (e : Evidence) :
    review check_e2036c93dbaf_26 e = .allowed ↔ established check_e2036c93dbaf_26 e :=
  established_iff check_e2036c93dbaf_26 e
example : tests check_e2036c93dbaf_26 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《温州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810919050f2
原文节选
第四十三条（节选）　市人民代表大会及其常务委员会在拟举行会议审议表决法规草案三十日前，可以将该法规草案修改稿报送省人民代表大会常务委员会法制工作委员会征询意见。
许可条件与完整事项
-/
def check_e2036c93dbaf_43 : Rule := ⟨.may, some "市人民代表大会及其常务委员会在拟举行会议审议表决法规草案三十日前", none, .none, "将该法规草案修改稿报送省人民代表大会常务委员会法制工作委员会征询意见"⟩
theorem rule_e2036c93dbaf_43 (e : Evidence) :
    review check_e2036c93dbaf_43 e = .allowed ↔ established check_e2036c93dbaf_43 e :=
  established_iff check_e2036c93dbaf_43 e
example : tests check_e2036c93dbaf_43 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《温州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc94143d4966
原文节选
第二十二条（节选）　市、县（市、区）人民政府及其有关部门可以建立和完善家政服务机构和从业人员评先评优机制，对诚信经营、贡献突出的家政服务机构和诚实守信、优质服务的家政服务人员给予褒扬和奖励，对家政服务业典型事例进行宣传。
许可条件与完整事项
-/
def check_a77f55251856_22 : Rule := ⟨.may, none, some "市、县（市、区）人民政府及其有关部门", .none, "建立和完善家政服务机构和从业人员评先评优机制，对诚信经营、贡献突出的家政服务机构和诚实守信、优质服务的家政服务人员给予褒扬和奖励，对家政服务业典型事例进行宣传"⟩
theorem rule_a77f55251856_22 (e : Evidence) :
    review check_a77f55251856_22 e = .allowed ↔ established check_a77f55251856_22 e :=
  established_iff check_a77f55251856_22 e
example : tests check_a77f55251856_22 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《温州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a80a33c3da3
原文节选
第十三条（节选）　市、县（市）市容环境卫生主管部门可以会同规划、住房和城乡建设、市场监管、水利等部门，根据国家、省城市容貌标准，制定本行政区域的城市容貌标准，经本级人民政府批准后公布实施。
许可条件与完整事项
-/
def check_82ed56df4de1_13 : Rule := ⟨.may, none, some "市、县（市）市容环境卫生主管部门", .none, "会同规划、住房和城乡建设、市场监管、水利等部门，根据国家、省城市容貌标准，制定本行政区域的城市容貌标准，经本级人民政府批准后公布实施"⟩
theorem rule_82ed56df4de1_13 (e : Evidence) :
    review check_82ed56df4de1_13 e = .allowed ↔ established check_82ed56df4de1_13 e :=
  established_iff check_82ed56df4de1_13 e
example : tests check_82ed56df4de1_13 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《温州市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019449ba50170709
原文节选
第十一条（节选）　县（市、区）教育主管部门、乡镇人民政府可以按照必要、自愿的原则，引导乡村小规模学校学区内的义务教育适龄人口就近到乡镇寄宿制学校入学。
许可条件与依据
-/
def check_3a601538e98a_11 : Rule := ⟨.may, none, some "县（市、区）教育主管部门、乡镇人民政府", .basis "按照必要、自愿的原则", "引导乡村小规模学校学区内的义务教育适龄人口就近到乡镇寄宿制学校入学"⟩
theorem rule_3a601538e98a_11 (e : Evidence) :
    review check_3a601538e98a_11 e = .allowed ↔ established check_3a601538e98a_11 e :=
  established_iff check_3a601538e98a_11 e
example : tests check_3a601538e98a_11 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《温州市泰顺廊桥保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f7a622b94331
原文节选
第十七条（节选）　公示无异议的，可以予以撤销并向社会公布，同时报温州市文物主管部门备案。
许可条件与完整事项
-/
def check_b8aa228f2dde_17 : Rule := ⟨.may, some "公示无异议的", none, .none, "予以撤销并向社会公布，同时报温州市文物主管部门备案"⟩
theorem rule_b8aa228f2dde_17 (e : Evidence) :
    review check_b8aa228f2dde_17 e = .allowed ↔ established check_b8aa228f2dde_17 e :=
  established_iff check_b8aa228f2dde_17 e
example : tests check_b8aa228f2dde_17 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《温州市瓯柑保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b914947d34a32
原文节选
第十八条（节选）　取得瓯柑农作物种子生产经营许可证、具备一定规模的种苗产出能力的，瓯柑种苗生产经营者可以向市农业农村主管部门提出瓯柑良种繁育基地的认定申请，经市农业农村、自然资源和规划主管部门按照规定标准予以审查和认定，并向社会公布。
许可条件与完整事项
-/
def check_0c1985eb45d7_18 : Rule := ⟨.may, some "取得瓯柑农作物种子生产经营许可证、具备一定规模的种苗产出能力的", some "瓯柑种苗生产经营者", .none, "向市农业农村主管部门提出瓯柑良种繁育基地的认定申请，经市农业农村、自然资源和规划主管部门按照规定标准予以审查和认定，并向社会公布"⟩
theorem rule_0c1985eb45d7_18 (e : Evidence) :
    review check_0c1985eb45d7_18 e = .allowed ↔ established check_0c1985eb45d7_18 e :=
  established_iff check_0c1985eb45d7_18 e
example : tests check_0c1985eb45d7_18 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
