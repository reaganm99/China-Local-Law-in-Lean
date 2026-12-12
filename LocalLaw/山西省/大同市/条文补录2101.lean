import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《大同市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fa1d7ed61d1d
原文节选
第四条（节选）　乡、镇人民代表大会有权罢免乡、镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长。
行使条件与完整事项
-/
def check_5b8472ceeae1_4 : Rule := ⟨.right, none, some "乡、镇人民代表大会", .none, "罢免乡、镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长"⟩
theorem rule_5b8472ceeae1_4 (e : Evidence) :
    review check_5b8472ceeae1_4 e = .entitled ↔ established check_5b8472ceeae1_4 e :=
  established_iff check_5b8472ceeae1_4 e
example : tests check_5b8472ceeae1_4 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第十三条（节选）　市人民代表大会常务委员会可以安排参加专题调查研究的代表列席常务委员会会议，听取专项工作报告，提出意见。
许可条件与完整事项
-/
def check_d204bd00ac2f_13 : Rule := ⟨.may, none, some "市人民代表大会常务委员会", .none, "安排参加专题调查研究的代表列席常务委员会会议，听取专项工作报告，提出意见"⟩
theorem rule_d204bd00ac2f_13 (e : Evidence) :
    review check_d204bd00ac2f_13 e = .allowed ↔ established check_d204bd00ac2f_13 e :=
  established_iff check_d204bd00ac2f_13 e
example : tests check_d204bd00ac2f_13 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第十一条（节选）　代表团可以分设若干代表小组。
许可条件与完整事项
-/
def check_c1021ec9d121_11 : Rule := ⟨.may, none, some "代表团", .none, "分设若干代表小组"⟩
theorem rule_c1021ec9d121_11 (e : Evidence) :
    review check_c1021ec9d121_11 e = .allowed ↔ established check_c1021ec9d121_11 e :=
  established_iff check_c1021ec9d121_11 e
example : tests check_c1021ec9d121_11 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第二十一条（节选）　代表大会会议可以举行新闻发布会、记者会。
许可条件与完整事项
-/
def check_c1021ec9d121_21 : Rule := ⟨.may, none, some "代表大会会议", .none, "举行新闻发布会、记者会"⟩
theorem rule_c1021ec9d121_21 (e : Evidence) :
    review check_c1021ec9d121_21 e = .allowed ↔ established check_c1021ec9d121_21 e :=
  established_iff check_c1021ec9d121_21 e
example : tests check_c1021ec9d121_21 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第六十四条（节选）　经主持人同意，可以适当延长发言时间。
许可条件与完整事项
-/
def check_c1021ec9d121_64 : Rule := ⟨.may, some "经主持人同意", none, .none, "适当延长发言时间"⟩
theorem rule_c1021ec9d121_64 (e : Evidence) :
    review check_c1021ec9d121_64 e = .allowed ↔ established check_c1021ec9d121_64 e :=
  established_iff check_c1021ec9d121_64 e
example : tests check_c1021ec9d121_64 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《大同市农村自建房屋质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f673fc4761b25
原文节选
第六条（节选）　村（居）民委员会可以为村民提供农村自建房屋建设有关审批手续的代办服务，指导村民依法实施农村自建房屋建设活动。
许可条件与完整事项
-/
def check_ffef50bce652_6 : Rule := ⟨.may, none, some "村（居）民委员会", .none, "为村民提供农村自建房屋建设有关审批手续的代办服务，指导村民依法实施农村自建房屋建设活动"⟩
theorem rule_ffef50bce652_6 (e : Evidence) :
    review check_ffef50bce652_6 e = .allowed ↔ established check_ffef50bce652_6 e :=
  established_iff check_ffef50bce652_6 e
example : tests check_ffef50bce652_6 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文节选
第四十二条（节选）　市人民政府、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及县、区的人民代表大会常务委员会可以向市人民代表大会常务委员会提出地方性法规解释要求。
许可条件与完整事项
-/
def check_96651660d287_42 : Rule := ⟨.may, none, some "市人民政府、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及县、区的人民代表大会常务委员会", .none, "向市人民代表大会常务委员会提出地方性法规解释要求"⟩
theorem rule_96651660d287_42 (e : Evidence) :
    review check_96651660d287_42 e = .allowed ↔ established check_96651660d287_42 e :=
  established_iff check_96651660d287_42 e
example : tests check_96651660d287_42 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第十五条（节选）　市、县城乡规划主管部门以及镇人民政府可以依据控制性详细规划组织编制重要地块的修建性详细规划，报市、县人民政府审批；
许可条件与依据
-/
def check_f61218c63b89_15 : Rule := ⟨.may, none, some "市、县城乡规划主管部门以及镇人民政府", .basis "依据控制性详细规划组织编制重要地块的修建性详细规划", "报市、县人民政府审批"⟩
theorem rule_f61218c63b89_15 (e : Evidence) :
    review check_f61218c63b89_15 e = .allowed ↔ established check_f61218c63b89_15 e :=
  established_iff check_f61218c63b89_15 e
example : tests check_f61218c63b89_15 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《大同市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f83281f321c9
原文节选
第二十九条（节选）　村民委员会、居民委员会、业主委员会、物业管理委员会可以根据相关公约划定本居住区内的犬只活动区，并设置相应的环境卫生设施。
许可条件与完整事项
-/
def check_5432534a8641_29 : Rule := ⟨.may, none, some "村民委员会、居民委员会、业主委员会、物业管理委员会", .none, "根据相关公约划定本居住区内的犬只活动区，并设置相应的环境卫生设施"⟩
theorem rule_5432534a8641_29 (e : Evidence) :
    review check_5432534a8641_29 e = .allowed ↔ established check_5432534a8641_29 e :=
  established_iff check_5432534a8641_29 e
example : tests check_5432534a8641_29 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《大同市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9413daf5037
原文节选
第十六条（节选）　市、县（区）人民政府可以根据实际需要划定大气污染防治重点区域，并建立区域间的联防联控机制，共享大气环境质量信息，促进区域大气环境质量改善。
许可条件与完整事项
-/
def check_6937638dab03_16 : Rule := ⟨.may, none, some "市、县（区）人民政府", .none, "根据实际需要划定大气污染防治重点区域，并建立区域间的联防联控机制，共享大气环境质量信息，促进区域大气环境质量改善"⟩
theorem rule_6937638dab03_16 (e : Evidence) :
    review check_6937638dab03_16 e = .allowed ↔ established check_6937638dab03_16 e :=
  established_iff check_6937638dab03_16 e
example : tests check_6937638dab03_16 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《大同市村务公开条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744799ab360453
原文节选
第十六条（节选）　民主理财小组有权代表村民对村财务收支情况进行审查，提出建议和意见。
行使条件与完整事项
-/
def check_6b9f14cb7402_16 : Rule := ⟨.right, none, some "民主理财小组", .none, "代表村民对村财务收支情况进行审查，提出建议和意见"⟩
theorem rule_6b9f14cb7402_16 (e : Evidence) :
    review check_6b9f14cb7402_16 e = .entitled ↔ established check_6b9f14cb7402_16 e :=
  established_iff check_6b9f14cb7402_16 e
example : tests check_6b9f14cb7402_16 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《大同市煤炭资源保护办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c66b5d40735
原文节选
第十条（节选）　县（区）规划和自然资源主管部门和能源主管部门可以根据县（区）矿产资源规划组织编制本行政区的煤炭资源专项规划和煤炭生产开发规划，逐级上报省级主管部门批准后实施。
许可条件与依据
-/
def check_a58592d3c24a_10 : Rule := ⟨.may, none, some "县（区）规划和自然资源主管部门和能源主管部门", .basis "根据县（区）矿产资源规划组织编制本行政区的煤炭资源专项规划和煤炭生产开发规划", "逐级上报省级主管部门批准后实施"⟩
theorem rule_a58592d3c24a_10 (e : Evidence) :
    review check_a58592d3c24a_10 e = .allowed ↔ established check_a58592d3c24a_10 e :=
  established_iff check_a58592d3c24a_10 e
example : tests check_a58592d3c24a_10 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
