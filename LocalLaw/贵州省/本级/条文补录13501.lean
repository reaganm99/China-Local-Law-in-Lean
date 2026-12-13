import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《贵州省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d1159845214fb
原文节选
第三条（节选）　乡、民族乡、镇人民代表大会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，依照宪法和法律规定行使职权。
转引依据与办理记录
-/
def check_4e7888ee4e7a_3 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，", "宪法和法律规定", "行使职权", .direct⟩
theorem rule_4e7888ee4e7a_3 (e : Evidence) :
    documented check_4e7888ee4e7a_3 e = true ↔ e.sameVersion = true ∧ e.inScope check_4e7888ee4e7a_3.matter = .yes ∧
      e.identified check_4e7888ee4e7a_3.basis = .yes ∧ e.fits check_4e7888ee4e7a_3.matter check_4e7888ee4e7a_3.basis = .yes ∧
      condition check_4e7888ee4e7a_3.mode e = true ∧ e.performed check_4e7888ee4e7a_3.basis check_4e7888ee4e7a_3.action = .yes :=
  documented_iff check_4e7888ee4e7a_3 e
example : tests check_4e7888ee4e7a_3 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《贵州省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d316f1cce
原文节选
第二十九条（节选）　省人民政府可根据本条例制定实施办法。
转引依据与办理记录
-/
def check_aa7ebbb6ff91_29 : Rule :=
  ⟨"省人民政府可", "本条例", "制定实施办法", .direct⟩
theorem rule_aa7ebbb6ff91_29 (e : Evidence) :
    documented check_aa7ebbb6ff91_29 e = true ↔ e.sameVersion = true ∧ e.inScope check_aa7ebbb6ff91_29.matter = .yes ∧
      e.identified check_aa7ebbb6ff91_29.basis = .yes ∧ e.fits check_aa7ebbb6ff91_29.matter check_aa7ebbb6ff91_29.basis = .yes ∧
      condition check_aa7ebbb6ff91_29.mode e = true ∧ e.performed check_aa7ebbb6ff91_29.basis check_aa7ebbb6ff91_29.action = .yes :=
  documented_iff check_aa7ebbb6ff91_29 e
example : tests check_aa7ebbb6ff91_29 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《贵州省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886bb49f7f0c44
原文节选
第九条（节选）　在视察、调研、执法检查等工作中，发现确需审议的其他重大事项，由有提案权的相关主体按照本规定的程序提出。
转引依据与办理记录
-/
def check_a4ac14d3c07d_9 : Rule :=
  ⟨"在视察、调研、执法检查等工作中，发现确需审议的其他重大事项，由有提案权的相关主体", "本规定的程序", "提出", .direct⟩
theorem rule_a4ac14d3c07d_9 (e : Evidence) :
    documented check_a4ac14d3c07d_9 e = true ↔ e.sameVersion = true ∧ e.inScope check_a4ac14d3c07d_9.matter = .yes ∧
      e.identified check_a4ac14d3c07d_9.basis = .yes ∧ e.fits check_a4ac14d3c07d_9.matter check_a4ac14d3c07d_9.basis = .yes ∧
      condition check_a4ac14d3c07d_9.mode e = true ∧ e.performed check_a4ac14d3c07d_9.basis check_a4ac14d3c07d_9.action = .yes :=
  documented_iff check_a4ac14d3c07d_9 e
example : tests check_a4ac14d3c07d_9 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第四十九条（节选）　省人民代表大会会议选举、补选省人民代表大会常务委员会组成人员，省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长，本省出席全国人民代表大会代表，决定省人民代表大会专门委员会组成人员人选，依照《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》的规定进行。
转引依据与办理记录
-/
def check_98c09cfc92aa_49 : Rule :=
  ⟨"省人民代表大会会议选举、补选省人民代表大会常务委员会组成人员，省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长，本省出席全国人民代表大会代表，决定省人民代表大会专门委员会组成人员人选，", "《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》的规定", "进行", .direct⟩
theorem rule_98c09cfc92aa_49 (e : Evidence) :
    documented check_98c09cfc92aa_49 e = true ↔ e.sameVersion = true ∧ e.inScope check_98c09cfc92aa_49.matter = .yes ∧
      e.identified check_98c09cfc92aa_49.basis = .yes ∧ e.fits check_98c09cfc92aa_49.matter check_98c09cfc92aa_49.basis = .yes ∧
      condition check_98c09cfc92aa_49.mode e = true ∧ e.performed check_98c09cfc92aa_49.basis check_98c09cfc92aa_49.action = .yes :=
  documented_iff check_98c09cfc92aa_49 e
example : tests check_98c09cfc92aa_49 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《贵州省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa1814be0
原文节选
第四十四条（节选）　企业化管理的事业单位、民办非企业单位和个体经济组织参照本条例开展工资集体协商。
参照依据与可比性记录
-/
def check_4b1ba96c0783_44 : Rule :=
  ⟨"企业化管理的事业单位、民办非企业单位和个体经济组织", "本条例", "开展工资集体协商", .reference⟩
theorem rule_4b1ba96c0783_44 (e : Evidence) :
    documented check_4b1ba96c0783_44 e = true ↔ e.sameVersion = true ∧ e.inScope check_4b1ba96c0783_44.matter = .yes ∧
      e.identified check_4b1ba96c0783_44.basis = .yes ∧ e.fits check_4b1ba96c0783_44.matter check_4b1ba96c0783_44.basis = .yes ∧
      condition check_4b1ba96c0783_44.mode e = true ∧ e.performed check_4b1ba96c0783_44.basis check_4b1ba96c0783_44.action = .yes :=
  documented_iff check_4b1ba96c0783_44 e
example : tests check_4b1ba96c0783_44 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第六十三条（节选）　（五）村道，是指不属于乡道以上公路，直接为农村经济、村民生产生活服务，纳入公路规划并按照公路技术标准建设或者已经建成并符合国家农村公路统计标准的建制村所辖区域内公路、建制村之间的联络公路、建制村与乡道以上之间的联络公路。
转引依据与办理记录
-/
def check_fe13ece2359a_63 : Rule :=
  ⟨"（五）村道，是指不属于乡道以上公路，直接为农村经济、村民生产生活服务，纳入公路规划并", "公路技术标准", "建设或者已经建成并符合国家农村公路统计标准的建制村所辖区域内公路、建制村之间的联络公路、建制村与乡道以上之间的联络公路", .direct⟩
theorem rule_fe13ece2359a_63 (e : Evidence) :
    documented check_fe13ece2359a_63 e = true ↔ e.sameVersion = true ∧ e.inScope check_fe13ece2359a_63.matter = .yes ∧
      e.identified check_fe13ece2359a_63.basis = .yes ∧ e.fits check_fe13ece2359a_63.matter check_fe13ece2359a_63.basis = .yes ∧
      condition check_fe13ece2359a_63.mode e = true ∧ e.performed check_fe13ece2359a_63.basis check_fe13ece2359a_63.action = .yes :=
  documented_iff check_fe13ece2359a_63 e
example : tests check_fe13ece2359a_63 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《贵州省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee8ebd292ee4
原文节选
第十条（节选）　华侨可以在本省依法成立社会团体，并依照法律、法规和章程开展活动，其合法权益受法律保护。
转引依据与办理记录
-/
def check_4e438a91b81e_10 : Rule :=
  ⟨"华侨可以在本省依法成立社会团体，并", "法律、法规和章程", "开展活动，其合法权益受法律保护", .direct⟩
theorem rule_4e438a91b81e_10 (e : Evidence) :
    documented check_4e438a91b81e_10 e = true ↔ e.sameVersion = true ∧ e.inScope check_4e438a91b81e_10.matter = .yes ∧
      e.identified check_4e438a91b81e_10.basis = .yes ∧ e.fits check_4e438a91b81e_10.matter check_4e438a91b81e_10.basis = .yes ∧
      condition check_4e438a91b81e_10.mode e = true ∧ e.performed check_4e438a91b81e_10.basis check_4e438a91b81e_10.action = .yes :=
  documented_iff check_4e438a91b81e_10 e
example : tests check_4e438a91b81e_10 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《贵州省古树名木大树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101721760080f46d6
原文节选
第二十一条（节选）　养护责任主体应当按照养护协议的要求和养护技术标准，对古树名木大树进行经常性的看护，对其生长情况进行观测，制止或者报告各种损害古树名木大树的行为。
转引依据与办理记录
-/
def check_e79eae5b1b8a_21 : Rule :=
  ⟨"养护责任主体应当", "养护协议的要求和养护技术标准", "对古树名木大树进行经常性的看护，对其生长情况进行观测，制止或者报告各种损害古树名木大树的行为", .direct⟩
theorem rule_e79eae5b1b8a_21 (e : Evidence) :
    documented check_e79eae5b1b8a_21 e = true ↔ e.sameVersion = true ∧ e.inScope check_e79eae5b1b8a_21.matter = .yes ∧
      e.identified check_e79eae5b1b8a_21.basis = .yes ∧ e.fits check_e79eae5b1b8a_21.matter check_e79eae5b1b8a_21.basis = .yes ∧
      condition check_e79eae5b1b8a_21.mode e = true ∧ e.performed check_e79eae5b1b8a_21.basis check_e79eae5b1b8a_21.action = .yes :=
  documented_iff check_e79eae5b1b8a_21 e
example : tests check_e79eae5b1b8a_21 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《贵州省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae3ab4dc0a93
原文节选
第三条（节选）　县级以上人民代表大会常务委员会坚持以习近平新时代中国特色社会主义思想为指导，贯彻习近平法治思想，坚持党的领导、人民当家作主、依法治国有机统一，依照法定权限和程序开展规范性文件备案审查工作，坚持有件必备、有备必审、有错必纠，保证党中央决策部署贯彻落实，保障宪法和法律实施，保护公民、法人和其他组织的合法权益，维护国家法制统一，促进制定机关提高规范性文件质量。
转引依据与办理记录
-/
def check_934a29169caa_3 : Rule :=
  ⟨"县级以上人民代表大会常务委员会坚持以习近平新时代中国特色社会主义思想为指导，贯彻习近平法治思想，坚持党的领导、人民当家作主、依法治国有机统一，", "法定权限和程序", "开展规范性文件备案审查工作，坚持有件必备、有备必审、有错必纠，保证党中央决策部署贯彻落实，保障宪法和法律实施，保护公民、法人和其他组织的合法权益，维护国家法制统一，促进制定机关提高规范性文件质量", .direct⟩
theorem rule_934a29169caa_3 (e : Evidence) :
    documented check_934a29169caa_3 e = true ↔ e.sameVersion = true ∧ e.inScope check_934a29169caa_3.matter = .yes ∧
      e.identified check_934a29169caa_3.basis = .yes ∧ e.fits check_934a29169caa_3.matter check_934a29169caa_3.basis = .yes ∧
      condition check_934a29169caa_3.mode e = true ∧ e.performed check_934a29169caa_3.basis check_934a29169caa_3.action = .yes :=
  documented_iff check_934a29169caa_3 e
example : tests check_934a29169caa_3 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《贵州省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae3ab4dc0a93
原文节选
第十九条（节选）　县级以上人民代表大会常务委员会按照有备必审的要求完善审查工作机制，细化审查内容，规范审查程序，对规范性文件综合运用主动审查、依申请审查、专项审查、移送审查和联合审查等方式进行审查。
转引依据与办理记录
-/
def check_934a29169caa_19 : Rule :=
  ⟨"县级以上人民代表大会常务委员会", "有备必审的要求", "完善审查工作机制，细化审查内容，规范审查程序，对规范性文件综合运用主动审查、依申请审查、专项审查、移送审查和联合审查等方式进行审查", .direct⟩
theorem rule_934a29169caa_19 (e : Evidence) :
    documented check_934a29169caa_19 e = true ↔ e.sameVersion = true ∧ e.inScope check_934a29169caa_19.matter = .yes ∧
      e.identified check_934a29169caa_19.basis = .yes ∧ e.fits check_934a29169caa_19.matter check_934a29169caa_19.basis = .yes ∧
      condition check_934a29169caa_19.mode e = true ∧ e.performed check_934a29169caa_19.basis check_934a29169caa_19.action = .yes :=
  documented_iff check_934a29169caa_19 e
example : tests check_934a29169caa_19 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《贵州省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116dd49c1ce7
原文节选
第五十四条（节选）　县级以上人民政府城乡规划主管部门及其工作人员违反本条例规定的，对直接负责的主管人员和其他直接责任人员，按照《中华人民共和国城乡规划法》等法律、法规的规定处理。
转引依据与办理记录
-/
def check_92bb440979f4_54 : Rule :=
  ⟨"县级以上人民政府城乡规划主管部门及其工作人员违反本条例规定的，对直接负责的主管人员和其他直接责任人员，", "《中华人民共和国城乡规划法》等法律、法规的规定", "处理", .direct⟩
theorem rule_92bb440979f4_54 (e : Evidence) :
    documented check_92bb440979f4_54 e = true ↔ e.sameVersion = true ∧ e.inScope check_92bb440979f4_54.matter = .yes ∧
      e.identified check_92bb440979f4_54.basis = .yes ∧ e.fits check_92bb440979f4_54.matter check_92bb440979f4_54.basis = .yes ∧
      condition check_92bb440979f4_54.mode e = true ∧ e.performed check_92bb440979f4_54.basis check_92bb440979f4_54.action = .yes :=
  documented_iff check_92bb440979f4_54 e
example : tests check_92bb440979f4_54 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第五十条（节选）　有关行业协会、商会依照法律法规和章程，发挥协调和自律作用，代表行业和会员向有关部门及时反映民营经济组织及其经营者的意见建议和合理诉求，为民营经济组织提供信息咨询、宣传培训、市场开拓、创业创新、权益保护、纠纷处理等方面的服务。
转引依据与办理记录
-/
def check_8717252db81a_50 : Rule :=
  ⟨"有关行业协会、商会", "法律法规和章程", "发挥协调和自律作用，代表行业和会员向有关部门及时反映民营经济组织及其经营者的意见建议和合理诉求，为民营经济组织提供信息咨询、宣传培训、市场开拓、创业创新、权益保护、纠纷处理等方面的服务", .direct⟩
theorem rule_8717252db81a_50 (e : Evidence) :
    documented check_8717252db81a_50 e = true ↔ e.sameVersion = true ∧ e.inScope check_8717252db81a_50.matter = .yes ∧
      e.identified check_8717252db81a_50.basis = .yes ∧ e.fits check_8717252db81a_50.matter check_8717252db81a_50.basis = .yes ∧
      condition check_8717252db81a_50.mode e = true ∧ e.performed check_8717252db81a_50.basis check_8717252db81a_50.action = .yes :=
  documented_iff check_8717252db81a_50 e
example : tests check_8717252db81a_50 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《贵州省红十字会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce352d0e2d
原文节选
第二条（节选）　红十字会是从事人道主义工作的社会救助团体，按照《中国红十字会章程》，依法独立自主地开展工作。
转引依据与办理记录
-/
def check_3f23b75b7416_2 : Rule :=
  ⟨"红十字会是从事人道主义工作的社会救助团体，", "《中国红十字会章程》", "依法独立自主地开展工作", .direct⟩
theorem rule_3f23b75b7416_2 (e : Evidence) :
    documented check_3f23b75b7416_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_3f23b75b7416_2.matter = .yes ∧
      e.identified check_3f23b75b7416_2.basis = .yes ∧ e.fits check_3f23b75b7416_2.matter check_3f23b75b7416_2.basis = .yes ∧
      condition check_3f23b75b7416_2.mode e = true ∧ e.performed check_3f23b75b7416_2.basis check_3f23b75b7416_2.action = .yes :=
  documented_iff check_3f23b75b7416_2 e
example : tests check_3f23b75b7416_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《贵州省红十字会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce352d0e2d
原文节选
第十一条（节选）　以红十字命名、冠名的，应当向县级以上红十字会提出申请，按照规定程序批准后，依法使用红十字标志和名称。
转引依据与办理记录
-/
def check_3f23b75b7416_11 : Rule :=
  ⟨"以红十字命名、冠名的，应当向县级以上红十字会提出申请，", "规定程序", "批准后，依法使用红十字标志和名称", .direct⟩
theorem rule_3f23b75b7416_11 (e : Evidence) :
    documented check_3f23b75b7416_11 e = true ↔ e.sameVersion = true ∧ e.inScope check_3f23b75b7416_11.matter = .yes ∧
      e.identified check_3f23b75b7416_11.basis = .yes ∧ e.fits check_3f23b75b7416_11.matter check_3f23b75b7416_11.basis = .yes ∧
      condition check_3f23b75b7416_11.mode e = true ∧ e.performed check_3f23b75b7416_11.basis check_3f23b75b7416_11.action = .yes :=
  documented_iff check_3f23b75b7416_11 e
example : tests check_3f23b75b7416_11 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
