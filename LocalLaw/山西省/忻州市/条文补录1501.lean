import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《忻州市乡村人居环境治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73b9961c7bc9
原文节选
第三十一条（节选）　鼓励村民合理利用菜园、果园、花园就地消纳生活污水。
鼓励事项
-/
def check_e42f7b6b9aee_31 : Rule := ⟨.encourage, "", none, "村民合理利用菜园、果园、花园就地消纳生活污水"⟩
theorem rule_e42f7b6b9aee_31 (e : Evidence) (c : Claim) :
    review check_e42f7b6b9aee_31 e c = .matchesText ↔ applies check_e42f7b6b9aee_31 e c :=
  matches_iff check_e42f7b6b9aee_31 e c
example : tests check_e42f7b6b9aee_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《忻州市乡村人居环境治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73b9961c7bc9
原文节选
第三十三条（节选）　鼓励秸秆打捆或者青贮（黄贮）进入养殖场、养殖户。
鼓励事项
-/
def check_e42f7b6b9aee_33 : Rule := ⟨.encourage, "", none, "秸秆打捆或者青贮（黄贮）进入养殖场、养殖户"⟩
theorem rule_e42f7b6b9aee_33 (e : Evidence) (c : Claim) :
    review check_e42f7b6b9aee_33 e c = .matchesText ↔ applies check_e42f7b6b9aee_33 e c :=
  matches_iff check_e42f7b6b9aee_33 e c
example : tests check_e42f7b6b9aee_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《忻州市代县历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781f2c488b3913
原文节选
第七条（节选）　鼓励单位和个人以捐赠、资助、提供技术服务或者提出建议等方式参与代县历史文化名城的保护工作。
鼓励事项
-/
def check_726f3aaf580b_7 : Rule := ⟨.encourage, "", none, "单位和个人以捐赠、资助、提供技术服务或者提出建议等方式参与代县历史文化名城的保护工作"⟩
theorem rule_726f3aaf580b_7 (e : Evidence) (c : Claim) :
    review check_726f3aaf580b_7 e c = .matchesText ↔ applies check_726f3aaf580b_7 e c :=
  matches_iff check_726f3aaf580b_7 e c
example : tests check_726f3aaf580b_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《忻州市代县历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781f2c488b3913
原文节选
第二十二条（节选）　鼓励和支持利用历史文化街区、历史文化风貌区、历史院落、历史建筑等开发旅游和文化产业项目。
鼓励与支持事项
-/
def check_726f3aaf580b_22 : Rule := ⟨.both, "", none, "利用历史文化街区、历史文化风貌区、历史院落、历史建筑等开发旅游和文化产业项目"⟩
theorem rule_726f3aaf580b_22 (e : Evidence) (c : Claim) :
    review check_726f3aaf580b_22 e c = .matchesText ↔ applies check_726f3aaf580b_22 e c :=
  matches_iff check_726f3aaf580b_22 e c
example : tests check_726f3aaf580b_22 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《忻州市佛光寺文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196af1c1171156d
原文节选
第二十八条（节选）　鼓励公民、法人和其他组织通过捐赠、投资、设立公益性基金、提供技术、宣传咨询、志愿服务等方式参与佛光寺文化景观的保护、修缮、展示、研究、交流和传承等。
鼓励事项
-/
def check_77e73790b1e4_28 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织通过捐赠、投资、设立公益性基金、提供技术、宣传咨询、志愿服务等方式参与佛光寺文化景观的保护、修缮、展示、研究、交流和传承等"⟩
theorem rule_77e73790b1e4_28 (e : Evidence) (c : Claim) :
    review check_77e73790b1e4_28 e c = .matchesText ↔ applies check_77e73790b1e4_28 e c :=
  matches_iff check_77e73790b1e4_28 e c
example : tests check_77e73790b1e4_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《忻州市地热水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882cee6d6c1011
原文节选
第二十八条（节选）　鼓励在沐浴养生、旅游休闲、医疗康养、地热采暖、种植养殖等方面梯级开发和综合利用地热水资源。
鼓励事项
-/
def check_dd9d1d476297_28 : Rule := ⟨.encourage, "", none, "在沐浴养生、旅游休闲、医疗康养、地热采暖、种植养殖等方面梯级开发和综合利用地热水资源"⟩
theorem rule_dd9d1d476297_28 (e : Evidence) (c : Claim) :
    review check_dd9d1d476297_28 e c = .matchesText ↔ applies check_dd9d1d476297_28 e c :=
  matches_iff check_dd9d1d476297_28 e c
example : tests check_dd9d1d476297_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《忻州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce56e75f646c
原文节选
第二十四条（节选）　鼓励家政服务机构和人员购买意外伤害等保险。
鼓励事项
-/
def check_bbe16b5affee_24 : Rule := ⟨.encourage, "", none, "家政服务机构和人员购买意外伤害等保险"⟩
theorem rule_bbe16b5affee_24 (e : Evidence) (c : Claim) :
    review check_bbe16b5affee_24 e c = .matchesText ↔ applies check_bbe16b5affee_24 e c :=
  matches_iff check_bbe16b5affee_24 e c
example : tests check_bbe16b5affee_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《忻州市有机旱作农业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882dc43495484f
原文节选
第九条（节选）　鼓励和支持有机旱作农业生产经营主体采用管灌、滴灌、喷灌、垄膜沟灌、膜下滴灌等节水模式。
鼓励与支持事项
-/
def check_f9ee8a9e03da_9 : Rule := ⟨.both, "", none, "有机旱作农业生产经营主体采用管灌、滴灌、喷灌、垄膜沟灌、膜下滴灌等节水模式"⟩
theorem rule_f9ee8a9e03da_9 (e : Evidence) (c : Claim) :
    review check_f9ee8a9e03da_9 e c = .matchesText ↔ applies check_f9ee8a9e03da_9 e c :=
  matches_iff check_f9ee8a9e03da_9 e c
example : tests check_f9ee8a9e03da_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《忻州市有机旱作农业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882dc43495484f
原文节选
第二十条（节选）　鼓励保险机构增加有机旱作农业特色种植保险业务。
鼓励事项
-/
def check_f9ee8a9e03da_20 : Rule := ⟨.encourage, "", none, "保险机构增加有机旱作农业特色种植保险业务"⟩
theorem rule_f9ee8a9e03da_20 (e : Evidence) (c : Claim) :
    review check_f9ee8a9e03da_20 e c = .matchesText ↔ applies check_f9ee8a9e03da_20 e c :=
  matches_iff check_f9ee8a9e03da_20 e c
example : tests check_f9ee8a9e03da_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《忻州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c8e6b7580e
原文节选
第七条（节选）　鼓励开展维护机动车停车秩序的志愿公益劝导活动。
鼓励事项
-/
def check_e15bc0ea569d_7 : Rule := ⟨.encourage, "", none, "开展维护机动车停车秩序的志愿公益劝导活动"⟩
theorem rule_e15bc0ea569d_7 (e : Evidence) (c : Claim) :
    review check_e15bc0ea569d_7 e c = .matchesText ↔ applies check_e15bc0ea569d_7 e c :=
  matches_iff check_e15bc0ea569d_7 e c
example : tests check_e15bc0ea569d_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《忻州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c8e6b7580e
原文节选
第十条（节选）　鼓励社会资本投资建设城市机动车停车场。
鼓励事项
-/
def check_e15bc0ea569d_10 : Rule := ⟨.encourage, "", none, "社会资本投资建设城市机动车停车场"⟩
theorem rule_e15bc0ea569d_10 (e : Evidence) (c : Claim) :
    review check_e15bc0ea569d_10 e c = .matchesText ↔ applies check_e15bc0ea569d_10 e c :=
  matches_iff check_e15bc0ea569d_10 e c
example : tests check_e15bc0ea569d_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《忻州市法兰产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aee4f9d2410e
原文节选
第十六条（节选）　支持现代物流、电子商务、金融服务、研发设计、检验检测、信息数据、人力资源、运营管理、知识产权交易等生产性服务业与法兰产业融合发展。
支持事项
-/
def check_30a8bf37de5d_16 : Rule := ⟨.support, "", none, "现代物流、电子商务、金融服务、研发设计、检验检测、信息数据、人力资源、运营管理、知识产权交易等生产性服务业与法兰产业融合发展"⟩
theorem rule_30a8bf37de5d_16 (e : Evidence) (c : Claim) :
    review check_30a8bf37de5d_16 e c = .matchesText ↔ applies check_30a8bf37de5d_16 e c :=
  matches_iff check_30a8bf37de5d_16 e c
example : tests check_30a8bf37de5d_16 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《忻州市温泉康养产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e82667c883490
原文节选
第二十二条（节选）　鼓励和支持温泉区域内农村集体组织依法对温泉资源进行开发、利用和保护。
鼓励与支持事项
-/
def check_f3026c79a05e_22 : Rule := ⟨.both, "", none, "温泉区域内农村集体组织依法对温泉资源进行开发、利用和保护"⟩
theorem rule_f3026c79a05e_22 (e : Evidence) (c : Claim) :
    review check_f3026c79a05e_22 e c = .matchesText ↔ applies check_f3026c79a05e_22 e c :=
  matches_iff check_f3026c79a05e_22 e c
example : tests check_f3026c79a05e_22 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《忻州市温泉康养产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e82667c883490
原文节选
第二十三条（节选）　鼓励和支持对温泉康养文化的搜集、整理、研究和推广。
鼓励与支持事项
-/
def check_f3026c79a05e_23 : Rule := ⟨.both, "", none, "对温泉康养文化的搜集、整理、研究和推广"⟩
theorem rule_f3026c79a05e_23 (e : Evidence) (c : Claim) :
    review check_f3026c79a05e_23 e c = .matchesText ↔ applies check_f3026c79a05e_23 e c :=
  matches_iff check_f3026c79a05e_23 e c
example : tests check_f3026c79a05e_23 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《忻州市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196c397871105e9
原文节选
第十条（节选）　鼓励电动车所有人主动置换或者报废超标电动车。
鼓励事项
-/
def check_b9a31a5a3abc_10 : Rule := ⟨.encourage, "", none, "电动车所有人主动置换或者报废超标电动车"⟩
theorem rule_b9a31a5a3abc_10 (e : Evidence) (c : Claim) :
    review check_b9a31a5a3abc_10 e c = .matchesText ↔ applies check_b9a31a5a3abc_10 e c :=
  matches_iff check_b9a31a5a3abc_10 e c
example : tests check_b9a31a5a3abc_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《忻州市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196c397871105e9
原文节选
第十二条（节选）　鼓励电动车生产者、销售者、所有人投保第三者责任险、人身意外伤害险和财产损失险等险种。
鼓励事项
-/
def check_b9a31a5a3abc_12 : Rule := ⟨.encourage, "", none, "电动车生产者、销售者、所有人投保第三者责任险、人身意外伤害险和财产损失险等险种"⟩
theorem rule_b9a31a5a3abc_12 (e : Evidence) (c : Claim) :
    review check_b9a31a5a3abc_12 e c = .matchesText ↔ applies check_b9a31a5a3abc_12 e c :=
  matches_iff check_b9a31a5a3abc_12 e c
example : tests check_b9a31a5a3abc_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《忻州市社区医疗服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce5eeee864d2
原文节选
第七条（节选）　鼓励社会力量举办的医疗机构提供社区医疗服务。
鼓励事项
-/
def check_84180c84804b_7 : Rule := ⟨.encourage, "", none, "社会力量举办的医疗机构提供社区医疗服务"⟩
theorem rule_84180c84804b_7 (e : Evidence) (c : Claim) :
    review check_84180c84804b_7 e c = .matchesText ↔ applies check_84180c84804b_7 e c :=
  matches_iff check_84180c84804b_7 e c
example : tests check_84180c84804b_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《忻州市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781f371d463848
原文节选
第九条（节选）　鼓励公民、法人和其他组织依法成立长城保护研究协会、组建长城保护志愿者队伍。
鼓励事项
-/
def check_b2f38f12b7e2_9 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织依法成立长城保护研究协会、组建长城保护志愿者队伍"⟩
theorem rule_b2f38f12b7e2_9 (e : Evidence) (c : Claim) :
    review check_b2f38f12b7e2_9 e c = .matchesText ↔ applies check_b2f38f12b7e2_9 e c :=
  matches_iff check_b2f38f12b7e2_9 e c
example : tests check_b2f38f12b7e2_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《忻州市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781f371d463848
原文节选
第十一条（节选）　鼓励公民、法人和其他组织依法通过捐资、捐赠、募集等方式筹集长城保护资金。
鼓励事项
-/
def check_b2f38f12b7e2_11 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织依法通过捐资、捐赠、募集等方式筹集长城保护资金"⟩
theorem rule_b2f38f12b7e2_11 (e : Evidence) (c : Claim) :
    review check_b2f38f12b7e2_11 e c = .matchesText ↔ applies check_b2f38f12b7e2_11 e c :=
  matches_iff check_b2f38f12b7e2_11 e c
example : tests check_b2f38f12b7e2_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《忻州市食品小作坊小经营店和小摊点服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8244a6691f72
原文节选
第十二条（节选）　鼓励市场经营者、摊位出租者对食品小作坊、小经营店和小摊点减免租赁、管理等费用。
鼓励事项
-/
def check_c120e6d173dc_12 : Rule := ⟨.encourage, "", none, "市场经营者、摊位出租者对食品小作坊、小经营店和小摊点减免租赁、管理等费用"⟩
theorem rule_c120e6d173dc_12 (e : Evidence) (c : Claim) :
    review check_c120e6d173dc_12 e c = .matchesText ↔ applies check_c120e6d173dc_12 e c :=
  matches_iff check_c120e6d173dc_12 e c
example : tests check_c120e6d173dc_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《忻州市食品小作坊小经营店和小摊点服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8244a6691f72
原文节选
第十五条（节选）　鼓励集中生产经营场所内的食品小作坊、小经营店和小摊点公示食品种类、用量、原料等基本信息。
鼓励事项
-/
def check_c120e6d173dc_15 : Rule := ⟨.encourage, "", none, "集中生产经营场所内的食品小作坊、小经营店和小摊点公示食品种类、用量、原料等基本信息"⟩
theorem rule_c120e6d173dc_15 (e : Evidence) (c : Claim) :
    review check_c120e6d173dc_15 e c = .matchesText ↔ applies check_c120e6d173dc_15 e c :=
  matches_iff check_c120e6d173dc_15 e c
example : tests check_c120e6d173dc_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
