import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《西藏自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba01900a75302d68dd
原文节选
第十四条（节选）　鼓励培育和发展为家政、养老、托幼、医疗护理等提供服务的人力资源市场。
鼓励事项
-/
def check_be873c80843f_14 : Rule := ⟨.encourage, "", none, "培育和发展为家政、养老、托幼、医疗护理等提供服务的人力资源市场"⟩
theorem rule_be873c80843f_14 (e : Evidence) (c : Claim) :
    review check_be873c80843f_14 e c = .matchesText ↔ applies check_be873c80843f_14 e c :=
  matches_iff check_be873c80843f_14 e c
example : tests check_be873c80843f_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba01900a75302d68dd
原文节选
第二十七条（节选）　鼓励和支持经营性人力资源服务机构开展共享用工、共享服务等新兴人力资源服务。
鼓励与支持事项
-/
def check_be873c80843f_27 : Rule := ⟨.both, "", none, "经营性人力资源服务机构开展共享用工、共享服务等新兴人力资源服务"⟩
theorem rule_be873c80843f_27 (e : Evidence) (c : Claim) :
    review check_be873c80843f_27 e c = .matchesText ↔ applies check_be873c80843f_27 e c :=
  matches_iff check_be873c80843f_27 e c
example : tests check_be873c80843f_27 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b1343ca63117d
原文节选
第五十一条（节选）　鼓励人民调解委员会设立单位和人民调解员协会为人民调解员购买人身意外伤害保险等。
鼓励事项
-/
def check_396b79cd5006_51 : Rule := ⟨.encourage, "", none, "人民调解委员会设立单位和人民调解员协会为人民调解员购买人身意外伤害保险等"⟩
theorem rule_396b79cd5006_51 (e : Evidence) (c : Claim) :
    review check_396b79cd5006_51 e c = .matchesText ↔ applies check_396b79cd5006_51 e c :=
  matches_iff check_396b79cd5006_51 e c
example : tests check_396b79cd5006_51 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861606d3ea04a1
原文节选
第二十三条（节选）　鼓励中小企业参与乡村振兴建设。
鼓励事项
-/
def check_f0133d5db50e_23 : Rule := ⟨.encourage, "", none, "中小企业参与乡村振兴建设"⟩
theorem rule_f0133d5db50e_23 (e : Evidence) (c : Claim) :
    review check_f0133d5db50e_23 e c = .matchesText ↔ applies check_f0133d5db50e_23 e c :=
  matches_iff check_f0133d5db50e_23 e c
example : tests check_f0133d5db50e_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861606d3ea04a1
原文节选
第二十六条（节选）　鼓励中小企业投保知识产权保险；
鼓励事项
-/
def check_f0133d5db50e_26 : Rule := ⟨.encourage, "", none, "中小企业投保知识产权保险"⟩
theorem rule_f0133d5db50e_26 (e : Evidence) (c : Claim) :
    review check_f0133d5db50e_26 e c = .matchesText ↔ applies check_f0133d5db50e_26 e c :=
  matches_iff check_f0133d5db50e_26 e c
example : tests check_f0133d5db50e_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861606d3ea04a1
原文节选
第二十七条（节选）　鼓励和支持中小企业实施节能环保、清洁生产、资源综合利用等技术改造和创新。
鼓励与支持事项
-/
def check_f0133d5db50e_27 : Rule := ⟨.both, "", none, "中小企业实施节能环保、清洁生产、资源综合利用等技术改造和创新"⟩
theorem rule_f0133d5db50e_27 (e : Evidence) (c : Claim) :
    review check_f0133d5db50e_27 e c = .matchesText ↔ applies check_f0133d5db50e_27 e c :=
  matches_iff check_f0133d5db50e_27 e c
example : tests check_f0133d5db50e_27 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926f3f00d033c4
原文节选
第七条（节选）　鼓励支持公民、法人和其他组织依法参与社区治理工作。
鼓励与支持事项
-/
def check_c4abc0ad9c84_7 : Rule := ⟨.both, "", none, "公民、法人和其他组织依法参与社区治理工作"⟩
theorem rule_c4abc0ad9c84_7 (e : Evidence) (c : Claim) :
    review check_c4abc0ad9c84_7 e c = .matchesText ↔ applies check_c4abc0ad9c84_7 e c :=
  matches_iff check_c4abc0ad9c84_7 e c
example : tests check_c4abc0ad9c84_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926f3f00d033c4
原文节选
第十二条（节选）　鼓励支持社会资本投资、建设、运营社区便民服务设施。
鼓励与支持事项
-/
def check_c4abc0ad9c84_12 : Rule := ⟨.both, "", none, "社会资本投资、建设、运营社区便民服务设施"⟩
theorem rule_c4abc0ad9c84_12 (e : Evidence) (c : Claim) :
    review check_c4abc0ad9c84_12 e c = .matchesText ↔ applies check_c4abc0ad9c84_12 e c :=
  matches_iff check_c4abc0ad9c84_12 e c
example : tests check_c4abc0ad9c84_12 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926f3f00d033c4
原文节选
第二十七条（节选）　鼓励支持各类社会组织为社区居民提供服务。
鼓励与支持事项
-/
def check_c4abc0ad9c84_27 : Rule := ⟨.both, "", none, "各类社会组织为社区居民提供服务"⟩
theorem rule_c4abc0ad9c84_27 (e : Evidence) (c : Claim) :
    review check_c4abc0ad9c84_27 e c = .matchesText ↔ applies check_c4abc0ad9c84_27 e c :=
  matches_iff check_c4abc0ad9c84_27 e c
example : tests check_c4abc0ad9c84_27 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139bb762923b3
原文节选
第四十条（节选）　鼓励公务用车和公共交通、出租车、环境卫生、邮政、景区摆渡等行业用车使用新能源机动车。
鼓励事项
-/
def check_1c5e40ec8ca9_40 : Rule := ⟨.encourage, "", none, "公务用车和公共交通、出租车、环境卫生、邮政、景区摆渡等行业用车使用新能源机动车"⟩
theorem rule_1c5e40ec8ca9_40 (e : Evidence) (c : Claim) :
    review check_1c5e40ec8ca9_40 e c = .matchesText ↔ applies check_1c5e40ec8ca9_40 e c :=
  matches_iff check_1c5e40ec8ca9_40 e c
example : tests check_1c5e40ec8ca9_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区学习、使用和发展藏语文的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab83d005192d
原文节选
第九条（节选）　鼓励和支持科研机构、科技人员、文艺工作者用藏语文进行科普宣传、文艺创作和演出。
鼓励与支持事项
-/
def check_530fdc978db8_9 : Rule := ⟨.both, "", none, "科研机构、科技人员、文艺工作者用藏语文进行科普宣传、文艺创作和演出"⟩
theorem rule_530fdc978db8_9 (e : Evidence) (c : Claim) :
    review check_530fdc978db8_9 e c = .matchesText ↔ applies check_530fdc978db8_9 e c :=
  matches_iff check_530fdc978db8_9 e c
example : tests check_530fdc978db8_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbcb103cbb
原文节选
第四十一条（节选）　自治区鼓励教科书循环使用。
鼓励事项
-/
def check_b7c3d480147a_41 : Rule := ⟨.encourage, "自治区", none, "教科书循环使用"⟩
theorem rule_b7c3d480147a_41 (e : Evidence) (c : Claim) :
    review check_b7c3d480147a_41 e c = .matchesText ↔ applies check_b7c3d480147a_41 e c :=
  matches_iff check_b7c3d480147a_41 e c
example : tests check_b7c3d480147a_41 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aba35b6220d4
原文节选
第三十七条（节选）　自治区鼓励依法设立的融资担保机构为科技成果转化提供融资担保。
鼓励事项
-/
def check_62a7c8aac3fc_37 : Rule := ⟨.encourage, "自治区", none, "依法设立的融资担保机构为科技成果转化提供融资担保"⟩
theorem rule_62a7c8aac3fc_37 (e : Evidence) (c : Claim) :
    review check_62a7c8aac3fc_37 e c = .matchesText ↔ applies check_62a7c8aac3fc_37 e c :=
  matches_iff check_62a7c8aac3fc_37 e c
example : tests check_62a7c8aac3fc_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aba35b6220d4
原文节选
第三十九条（节选）　自治区支持企业通过股权交易、依法发行股票和债券等直接融资方式为科技成果转化项目进行融资。
支持事项
-/
def check_62a7c8aac3fc_39 : Rule := ⟨.support, "自治区", none, "企业通过股权交易、依法发行股票和债券等直接融资方式为科技成果转化项目进行融资"⟩
theorem rule_62a7c8aac3fc_39 (e : Evidence) (c : Claim) :
    review check_62a7c8aac3fc_39 e c = .matchesText ↔ applies check_62a7c8aac3fc_39 e c :=
  matches_iff check_62a7c8aac3fc_39 e c
example : tests check_62a7c8aac3fc_39 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e555cf075b8
原文节选
第二十六条（节选）　鼓励科研院所、高等学校、技术推广机构、科学技术协会等单位为农牧民专业合作社提供技术咨询、科普宣传等服务；
鼓励事项
-/
def check_d65b11640eb8_26 : Rule := ⟨.encourage, "", none, "科研院所、高等学校、技术推广机构、科学技术协会等单位为农牧民专业合作社提供技术咨询、科普宣传等服务"⟩
theorem rule_d65b11640eb8_26 (e : Evidence) (c : Claim) :
    review check_d65b11640eb8_26 e c = .matchesText ↔ applies check_d65b11640eb8_26 e c :=
  matches_iff check_d65b11640eb8_26 e c
example : tests check_d65b11640eb8_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e555cf075b8
原文节选
第二十九条（节选）　鼓励和支持农牧民专业合作社开展农技推广、土地托管、代耕代种、统防统治、采集运输等农牧业生产性服务。
鼓励与支持事项
-/
def check_d65b11640eb8_29 : Rule := ⟨.both, "", none, "农牧民专业合作社开展农技推广、土地托管、代耕代种、统防统治、采集运输等农牧业生产性服务"⟩
theorem rule_d65b11640eb8_29 (e : Evidence) (c : Claim) :
    review check_d65b11640eb8_29 e c = .matchesText ↔ applies check_d65b11640eb8_29 e c :=
  matches_iff check_d65b11640eb8_29 e c
example : tests check_d65b11640eb8_29 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e555cf075b8
原文节选
第三十三条（节选）　鼓励市场主体、社会力量成立农牧民专业合作社服务机构。
鼓励事项
-/
def check_d65b11640eb8_33 : Rule := ⟨.encourage, "", none, "市场主体、社会力量成立农牧民专业合作社服务机构"⟩
theorem rule_d65b11640eb8_33 (e : Evidence) (c : Claim) :
    review check_d65b11640eb8_33 e c = .matchesText ↔ applies check_d65b11640eb8_33 e c :=
  matches_iff check_d65b11640eb8_33 e c
example : tests check_d65b11640eb8_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e555cf075b8
原文节选
第三十四条（节选）　鼓励外出务工人员、高等学校毕业生、职业学校毕业生、退役军人、科技人员等返乡下乡创办领办农牧民专业合作社；
鼓励事项
-/
def check_d65b11640eb8_34 : Rule := ⟨.encourage, "", none, "外出务工人员、高等学校毕业生、职业学校毕业生、退役军人、科技人员等返乡下乡创办领办农牧民专业合作社"⟩
theorem rule_d65b11640eb8_34 (e : Evidence) (c : Claim) :
    review check_d65b11640eb8_34 e c = .matchesText ↔ applies check_d65b11640eb8_34 e c :=
  matches_iff check_d65b11640eb8_34 e c
example : tests check_d65b11640eb8_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc98db5775c04
原文节选
第二十三条（节选）　鼓励社会主体依法参与土地整理。
鼓励事项
-/
def check_b0e19c782bc7_23 : Rule := ⟨.encourage, "", none, "社会主体依法参与土地整理"⟩
theorem rule_b0e19c782bc7_23 (e : Evidence) (c : Claim) :
    review check_b0e19c782bc7_23 e c = .matchesText ↔ applies check_b0e19c782bc7_23 e c :=
  matches_iff check_b0e19c782bc7_23 e c
example : tests check_b0e19c782bc7_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cdde450800ba9
原文节选
第二十六条（节选）　鼓励高校毕业生积极参加就业见习。
鼓励事项
-/
def check_c2c340bb3ca0_26 : Rule := ⟨.encourage, "", none, "高校毕业生积极参加就业见习"⟩
theorem rule_c2c340bb3ca0_26 (e : Evidence) (c : Claim) :
    review check_c2c340bb3ca0_26 e c = .matchesText ↔ applies check_c2c340bb3ca0_26 e c :=
  matches_iff check_c2c340bb3ca0_26 e c
example : tests check_c2c340bb3ca0_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f56fa535a3
原文节选
第九条（节选）　自治区鼓励公民建立个人档案；
鼓励事项
-/
def check_2baa97a9bbce_9 : Rule := ⟨.encourage, "自治区", none, "公民建立个人档案"⟩
theorem rule_2baa97a9bbce_9 (e : Evidence) (c : Claim) :
    review check_2baa97a9bbce_9 e c = .matchesText ↔ applies check_2baa97a9bbce_9 e c :=
  matches_iff check_2baa97a9bbce_9 e c
example : tests check_2baa97a9bbce_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f167801f21318
原文节选
第四十一条（节选）　自治区支持发展森林保险。
支持事项
-/
def check_e48b5233847f_41 : Rule := ⟨.support, "自治区", none, "发展森林保险"⟩
theorem rule_e48b5233847f_41 (e : Evidence) (c : Claim) :
    review check_e48b5233847f_41 e c = .matchesText ↔ applies check_e48b5233847f_41 e c :=
  matches_iff check_e48b5233847f_41 e c
example : tests check_e48b5233847f_41 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752e65b9a44d8
原文节选
第四条（节选）　鼓励和支持残疾人参与国家政治生活。
鼓励与支持事项
-/
def check_1dfd55235607_4 : Rule := ⟨.both, "", none, "残疾人参与国家政治生活"⟩
theorem rule_1dfd55235607_4 (e : Evidence) (c : Claim) :
    review check_1dfd55235607_4 e c = .matchesText ↔ applies check_1dfd55235607_4 e c :=
  matches_iff check_1dfd55235607_4 e c
example : tests check_1dfd55235607_4 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752e65b9a44d8
原文节选
第四十条（节选）　鼓励社会组织和个人购买残疾人福利性单位的产品和服务。
鼓励事项
-/
def check_1dfd55235607_40 : Rule := ⟨.encourage, "", none, "社会组织和个人购买残疾人福利性单位的产品和服务"⟩
theorem rule_1dfd55235607_40 (e : Evidence) (c : Claim) :
    review check_1dfd55235607_40 e c = .matchesText ↔ applies check_1dfd55235607_40 e c :=
  matches_iff check_1dfd55235607_40 e c
example : tests check_1dfd55235607_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128142f9c54cc
原文节选
第二十四条（节选）　鼓励血站和医疗机构开展血液保存与临床用血新技术的研究、推广和临床科学用血教育培训。
鼓励事项
-/
def check_942944ab0fa6_24 : Rule := ⟨.encourage, "", none, "血站和医疗机构开展血液保存与临床用血新技术的研究、推广和临床科学用血教育培训"⟩
theorem rule_942944ab0fa6_24 (e : Evidence) (c : Claim) :
    review check_942944ab0fa6_24 e c = .matchesText ↔ applies check_942944ab0fa6_24 e c :=
  matches_iff check_942944ab0fa6_24 e c
example : tests check_942944ab0fa6_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国畜牧法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f168ae3ad12a6
原文节选
第四十三条（节选）　鼓励科技成果持有者采取转让、许可、作价投资等方式进行科技成果转化。
鼓励事项
-/
def check_ba9b2324490a_43 : Rule := ⟨.encourage, "", none, "科技成果持有者采取转让、许可、作价投资等方式进行科技成果转化"⟩
theorem rule_ba9b2324490a_43 (e : Evidence) (c : Claim) :
    review check_ba9b2324490a_43 e c = .matchesText ↔ applies check_ba9b2324490a_43 e c :=
  matches_iff check_ba9b2324490a_43 e c
example : tests check_ba9b2324490a_43 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术普及法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab7dc29b1838
原文节选
第六条（节选）　支持有关社会组织和企事业单位及个人开展科普活动；
支持事项
-/
def check_e2d48b415f45_6 : Rule := ⟨.support, "", none, "有关社会组织和企事业单位及个人开展科普活动"⟩
theorem rule_e2d48b415f45_6 (e : Evidence) (c : Claim) :
    review check_e2d48b415f45_6 e c = .matchesText ↔ applies check_e2d48b415f45_6 e c :=
  matches_iff check_e2d48b415f45_6 e c
example : tests check_e2d48b415f45_6 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca348ad506fa3
原文节选
第二十二条（节选）　自治区支持符合条件的科技型企业利用资本市场推动自身发展。
支持事项
-/
def check_54079843570b_22 : Rule := ⟨.support, "自治区", some "符合条件的", "科技型企业利用资本市场推动自身发展"⟩
theorem rule_54079843570b_22 (e : Evidence) (c : Claim) :
    review check_54079843570b_22 e c = .matchesText ↔ applies check_54079843570b_22 e c :=
  matches_iff check_54079843570b_22 e c
example : tests check_54079843570b_22 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca348ad506fa3
原文节选
第四十条（节选）　鼓励科学技术人员自由探索、勇于承担风险。
鼓励事项
-/
def check_54079843570b_40 : Rule := ⟨.encourage, "", none, "科学技术人员自由探索、勇于承担风险"⟩
theorem rule_54079843570b_40 (e : Evidence) (c : Claim) :
    review check_54079843570b_40 e c = .matchesText ↔ applies check_54079843570b_40 e c :=
  matches_iff check_54079843570b_40 e c
example : tests check_54079843570b_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fdacba24d56
原文节选
第七条（节选）　支持红十字公益事业发展是全社会的共同责任。
支持事项
-/
def check_6a78d5be8e88_7 : Rule := ⟨.support, "", none, "红十字公益事业发展是全社会的共同责任"⟩
theorem rule_6a78d5be8e88_7 (e : Evidence) (c : Claim) :
    review check_6a78d5be8e88_7 e c = .matchesText ↔ applies check_6a78d5be8e88_7 e c :=
  matches_iff check_6a78d5be8e88_7 e c
example : tests check_6a78d5be8e88_7 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac2e875e24bf
原文节选
第二十三条（节选）　鼓励和支持有关部门进行水文预报的科学研究和应用。
鼓励与支持事项
-/
def check_ccf0a55f88fc_23 : Rule := ⟨.both, "", none, "有关部门进行水文预报的科学研究和应用"⟩
theorem rule_ccf0a55f88fc_23 (e : Evidence) (c : Claim) :
    review check_ccf0a55f88fc_23 e c = .matchesText ↔ applies check_ccf0a55f88fc_23 e c :=
  matches_iff check_ccf0a55f88fc_23 e c
example : tests check_ccf0a55f88fc_23 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文节选
第四十四条（节选）　鼓励社会各界积极参与地震应急避难场所的建设。
鼓励事项
-/
def check_c8a4fd7ea7a5_44 : Rule := ⟨.encourage, "", none, "社会各界积极参与地震应急避难场所的建设"⟩
theorem rule_c8a4fd7ea7a5_44 (e : Evidence) (c : Claim) :
    review check_c8a4fd7ea7a5_44 e c = .matchesText ↔ applies check_c8a4fd7ea7a5_44 e c :=
  matches_iff check_c8a4fd7ea7a5_44 e c
example : tests check_c8a4fd7ea7a5_44 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国青藏高原生态保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e4d2f607547
原文节选
第八条（节选）　自治区鼓励和支持单位和个人依法通过捐赠、资助、志愿服务等方式参与生态保护活动。
鼓励与支持事项
-/
def check_ded72bf6e466_8 : Rule := ⟨.both, "自治区", none, "单位和个人依法通过捐赠、资助、志愿服务等方式参与生态保护活动"⟩
theorem rule_ded72bf6e466_8 (e : Evidence) (c : Claim) :
    review check_ded72bf6e466_8 e c = .matchesText ↔ applies check_ded72bf6e466_8 e c :=
  matches_iff check_ded72bf6e466_8 e c
example : tests check_ded72bf6e466_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2c8b832a8
原文节选
第三十九条（节选）　鼓励和支持教育机构以开设相关课程等形式开展传播、弘扬优秀非物质文化遗产活动。
鼓励与支持事项
-/
def check_2f78473c90f6_39 : Rule := ⟨.both, "", none, "教育机构以开设相关课程等形式开展传播、弘扬优秀非物质文化遗产活动"⟩
theorem rule_2f78473c90f6_39 (e : Evidence) (c : Claim) :
    review check_2f78473c90f6_39 e c = .matchesText ↔ applies check_2f78473c90f6_39 e c :=
  matches_iff check_2f78473c90f6_39 e c
example : tests check_2f78473c90f6_39 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faf20e3bd5
原文节选
第二十七条（节选）　鼓励公民、法人和其他组织向志愿者组织和志愿服务活动捐赠、资助。
鼓励事项
-/
def check_4981980315b6_27 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织向志愿者组织和志愿服务活动捐赠、资助"⟩
theorem rule_4981980315b6_27 (e : Evidence) (c : Claim) :
    review check_4981980315b6_27 e c = .matchesText ↔ applies check_4981980315b6_27 e c :=
  matches_iff check_4981980315b6_27 e c
example : tests check_4981980315b6_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f35d960a1
原文节选
第三十六条（节选）　鼓励商业性保险公司开展旱灾保险业务。
鼓励事项
-/
def check_cc96109000b4_36 : Rule := ⟨.encourage, "", none, "商业性保险公司开展旱灾保险业务"⟩
theorem rule_cc96109000b4_36 (e : Evidence) (c : Claim) :
    review check_cc96109000b4_36 e c = .matchesText ↔ applies check_cc96109000b4_36 e c :=
  matches_iff check_cc96109000b4_36 e c
example : tests check_cc96109000b4_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16932ba812fa
原文节选
第二十九条（节选）　鼓励社会力量通过捐资、集资、出资等方式设立非国有文物收藏单位。
鼓励事项
-/
def check_51bd77633b37_29 : Rule := ⟨.encourage, "", none, "社会力量通过捐资、集资、出资等方式设立非国有文物收藏单位"⟩
theorem rule_51bd77633b37_29 (e : Evidence) (c : Claim) :
    review check_51bd77633b37_29 e c = .matchesText ↔ applies check_51bd77633b37_29 e c :=
  matches_iff check_51bd77633b37_29 e c
example : tests check_51bd77633b37_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文节选
第十九条（节选）　鼓励符合条件的企业和个人参与旅游投资、开发、建设和经营。
鼓励事项
-/
def check_88912db05c36_19 : Rule := ⟨.encourage, "", some "符合条件的", "企业和个人参与旅游投资、开发、建设和经营"⟩
theorem rule_88912db05c36_19 (e : Evidence) (c : Claim) :
    review check_88912db05c36_19 e c = .matchesText ↔ applies check_88912db05c36_19 e c :=
  matches_iff check_88912db05c36_19 e c
example : tests check_88912db05c36_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区气候资源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab74cb1017dd
原文节选
第二十五条（节选）　自治区鼓励和支持太阳能、风能、云水等气候资源的开发利用。
鼓励与支持事项
-/
def check_94a51d5fa0e1_25 : Rule := ⟨.both, "自治区", none, "太阳能、风能、云水等气候资源的开发利用"⟩
theorem rule_94a51d5fa0e1_25 (e : Evidence) (c : Claim) :
    review check_94a51d5fa0e1_25 e c = .matchesText ↔ applies check_94a51d5fa0e1_25 e c :=
  matches_iff check_94a51d5fa0e1_25 e c
example : tests check_94a51d5fa0e1_25 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf018616a04d97752a
原文节选
第十三条（节选）　鼓励和支持民族传统天文历算对气候预测的科学研究与应用；
鼓励与支持事项
-/
def check_dab0a617fa17_13 : Rule := ⟨.both, "", none, "民族传统天文历算对气候预测的科学研究与应用"⟩
theorem rule_dab0a617fa17_13 (e : Evidence) (c : Claim) :
    review check_dab0a617fa17_13 e c = .matchesText ↔ applies check_dab0a617fa17_13 e c :=
  matches_iff check_dab0a617fa17_13 e c
example : tests check_dab0a617fa17_13 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第九条（节选）　鼓励、支持社会力量开展消防公益活动。
鼓励与支持事项
-/
def check_a62c00e7ea04_9 : Rule := ⟨.both, "", none, "社会力量开展消防公益活动"⟩
theorem rule_a62c00e7ea04_9 (e : Evidence) (c : Claim) :
    review check_a62c00e7ea04_9 e c = .matchesText ↔ applies check_a62c00e7ea04_9 e c :=
  matches_iff check_a62c00e7ea04_9 e c
example : tests check_a62c00e7ea04_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a868c3f7a89
原文节选
第七条（节选）　自治区鼓励、支持单位和个人依法通过捐赠、资助、志愿服务等方式参与湿地保护活动。
鼓励与支持事项
-/
def check_78fb7a790ec8_7 : Rule := ⟨.both, "自治区", none, "单位和个人依法通过捐赠、资助、志愿服务等方式参与湿地保护活动"⟩
theorem rule_78fb7a790ec8_7 (e : Evidence) (c : Claim) :
    review check_78fb7a790ec8_7 e c = .matchesText ↔ applies check_78fb7a790ec8_7 e c :=
  matches_iff check_78fb7a790ec8_7 e c
example : tests check_78fb7a790ec8_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a868c3f7a89
原文节选
第二十八条（节选）　鼓励、支持当地居民通过社区共建、协议保护等形式参与湿地管护。
鼓励与支持事项
-/
def check_78fb7a790ec8_28 : Rule := ⟨.both, "", none, "当地居民通过社区共建、协议保护等形式参与湿地管护"⟩
theorem rule_78fb7a790ec8_28 (e : Evidence) (c : Claim) :
    review check_78fb7a790ec8_28 e c = .matchesText ↔ applies check_78fb7a790ec8_28 e c :=
  matches_iff check_78fb7a790ec8_28 e c
example : tests check_78fb7a790ec8_28 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a868c3f7a89
原文节选
第二十九条（节选）　自治区鼓励湿地生态保护地区与湿地生态受益地区人民政府通过协商或者市场机制进行地区间生态保护补偿。
鼓励事项
-/
def check_78fb7a790ec8_29 : Rule := ⟨.encourage, "自治区", none, "湿地生态保护地区与湿地生态受益地区人民政府通过协商或者市场机制进行地区间生态保护补偿"⟩
theorem rule_78fb7a790ec8_29 (e : Evidence) (c : Claim) :
    review check_78fb7a790ec8_29 e c = .matchesText ↔ applies check_78fb7a790ec8_29 e c :=
  matches_iff check_78fb7a790ec8_29 e c
example : tests check_78fb7a790ec8_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文节选
第八条（节选）　鼓励国内外投资者依法在本行政区域内勘查、开采矿产资源。
鼓励事项
-/
def check_94352a7cabee_8 : Rule := ⟨.encourage, "", none, "国内外投资者依法在本行政区域内勘查、开采矿产资源"⟩
theorem rule_94352a7cabee_8 (e : Evidence) (c : Claim) :
    review check_94352a7cabee_8 e c = .matchesText ↔ applies check_94352a7cabee_8 e c :=
  matches_iff check_94352a7cabee_8 e c
example : tests check_94352a7cabee_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a7da3697a29
原文节选
第二十七条（节选）　鼓励出租汽车采用新能源车型。
鼓励事项
-/
def check_0ee86020247a_27 : Rule := ⟨.encourage, "", none, "出租汽车采用新能源车型"⟩
theorem rule_0ee86020247a_27 (e : Evidence) (c : Claim) :
    review check_0ee86020247a_27 e c = .matchesText ↔ applies check_0ee86020247a_27 e c :=
  matches_iff check_0ee86020247a_27 e c
example : tests check_0ee86020247a_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
