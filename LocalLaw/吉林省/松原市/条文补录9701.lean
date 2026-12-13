import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《松原市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b9499b15c7
原文节选
第十五条（节选）　农村人居环境治理基础设施可以自行管理或者委托有管理能力的其他机构和自然人管理。
可选事项正反记录核对
-/
def check_9ba7285563b9_15 : Rule :=
  ⟨"农村人居环境治理基础设施", .choice, "自行管理或者委托有管理能力的其他机构和自然人管理"⟩
theorem rule_9ba7285563b9_15 (e : Evidence) :
    (review check_9ba7285563b9_15 e = present check_9ba7285563b9_15.mode ↔ eligible check_9ba7285563b9_15 e ∧
      e.confirms check_9ba7285563b9_15.conduct = .yes ∧ e.refutes check_9ba7285563b9_15.conduct = .no) ∧
    (review check_9ba7285563b9_15 e = absent check_9ba7285563b9_15.mode ↔ eligible check_9ba7285563b9_15 e ∧
      e.confirms check_9ba7285563b9_15.conduct = .no ∧ e.refutes check_9ba7285563b9_15.conduct = .yes) ∧
    (review check_9ba7285563b9_15 e = .conflict ↔ eligible check_9ba7285563b9_15 e ∧
      e.confirms check_9ba7285563b9_15.conduct = .yes ∧ e.refutes check_9ba7285563b9_15.conduct = .yes) :=
  outcomes check_9ba7285563b9_15 e
example : tests check_9ba7285563b9_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《松原市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bc8b7623ae9
原文节选
第二十四条（节选）　携带犬只乘坐出租汽车的，应当征得驾驶员以及同乘人员的同意，并怀抱犬只或者将犬只装入犬笼、犬袋。
应为事项正反记录核对
-/
def check_3a41ff4b21d5_24 : Rule :=
  ⟨"携带犬只乘坐出租汽车的，", .duty, "征得驾驶员以及同乘人员的同意，并怀抱犬只或者将犬只装入犬笼、犬袋"⟩
theorem rule_3a41ff4b21d5_24 (e : Evidence) :
    (review check_3a41ff4b21d5_24 e = present check_3a41ff4b21d5_24.mode ↔ eligible check_3a41ff4b21d5_24 e ∧
      e.confirms check_3a41ff4b21d5_24.conduct = .yes ∧ e.refutes check_3a41ff4b21d5_24.conduct = .no) ∧
    (review check_3a41ff4b21d5_24 e = absent check_3a41ff4b21d5_24.mode ↔ eligible check_3a41ff4b21d5_24 e ∧
      e.confirms check_3a41ff4b21d5_24.conduct = .no ∧ e.refutes check_3a41ff4b21d5_24.conduct = .yes) ∧
    (review check_3a41ff4b21d5_24 e = .conflict ↔ eligible check_3a41ff4b21d5_24 e ∧
      e.confirms check_3a41ff4b21d5_24.conduct = .yes ∧ e.refutes check_3a41ff4b21d5_24.conduct = .yes) :=
  outcomes check_3a41ff4b21d5_24 e
example : tests check_3a41ff4b21d5_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《松原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adafbdc504b3
原文节选
第十四条（节选）　在已建成和规划建设的热电联产集中供热范围内，不得新建、扩建除供热调峰锅炉以外的永久性供热锅炉。
禁止事项正反记录核对
-/
def check_940757cafb8c_14 : Rule :=
  ⟨"在已建成和规划建设的热电联产集中供热范围内，", .ban, "新建、扩建除供热调峰锅炉以外的永久性供热锅炉"⟩
theorem rule_940757cafb8c_14 (e : Evidence) :
    (review check_940757cafb8c_14 e = present check_940757cafb8c_14.mode ↔ eligible check_940757cafb8c_14 e ∧
      e.confirms check_940757cafb8c_14.conduct = .yes ∧ e.refutes check_940757cafb8c_14.conduct = .no) ∧
    (review check_940757cafb8c_14 e = absent check_940757cafb8c_14.mode ↔ eligible check_940757cafb8c_14 e ∧
      e.confirms check_940757cafb8c_14.conduct = .no ∧ e.refutes check_940757cafb8c_14.conduct = .yes) ∧
    (review check_940757cafb8c_14 e = .conflict ↔ eligible check_940757cafb8c_14 e ∧
      e.confirms check_940757cafb8c_14.conduct = .yes ∧ e.refutes check_940757cafb8c_14.conduct = .yes) :=
  outcomes check_940757cafb8c_14 e
example : tests check_940757cafb8c_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《松原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adafbdc504b3
原文节选
第二十三条（节选）　热经营企业应当科学、合理调配流量和热量输出。
应为事项正反记录核对
-/
def check_940757cafb8c_23 : Rule :=
  ⟨"热经营企业", .duty, "科学、合理调配流量和热量输出"⟩
theorem rule_940757cafb8c_23 (e : Evidence) :
    (review check_940757cafb8c_23 e = present check_940757cafb8c_23.mode ↔ eligible check_940757cafb8c_23 e ∧
      e.confirms check_940757cafb8c_23.conduct = .yes ∧ e.refutes check_940757cafb8c_23.conduct = .no) ∧
    (review check_940757cafb8c_23 e = absent check_940757cafb8c_23.mode ↔ eligible check_940757cafb8c_23 e ∧
      e.confirms check_940757cafb8c_23.conduct = .no ∧ e.refutes check_940757cafb8c_23.conduct = .yes) ∧
    (review check_940757cafb8c_23 e = .conflict ↔ eligible check_940757cafb8c_23 e ∧
      e.confirms check_940757cafb8c_23.conduct = .yes ∧ e.refutes check_940757cafb8c_23.conduct = .yes) :=
  outcomes check_940757cafb8c_23 e
example : tests check_940757cafb8c_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《松原市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e9a64860c2b
原文节选
第十二条（节选）　城市中的道路、给排水、供热、燃气、环卫设施、停车场、照明、交通、人防、供电、通讯、园林绿化、防洪、防震等市政公用设施应当与周围环境相协调,其所有者或者管理者负责维护,保持完好、整洁。
应为事项正反记录核对
-/
def check_aa906319a45d_12 : Rule :=
  ⟨"城市中的道路、给排水、供热、燃气、环卫设施、停车场、照明、交通、人防、供电、通讯、园林绿化、防洪、防震等市政公用设施", .duty, "与周围环境相协调,其所有者或者管理者负责维护,保持完好、整洁"⟩
theorem rule_aa906319a45d_12 (e : Evidence) :
    (review check_aa906319a45d_12 e = present check_aa906319a45d_12.mode ↔ eligible check_aa906319a45d_12 e ∧
      e.confirms check_aa906319a45d_12.conduct = .yes ∧ e.refutes check_aa906319a45d_12.conduct = .no) ∧
    (review check_aa906319a45d_12 e = absent check_aa906319a45d_12.mode ↔ eligible check_aa906319a45d_12 e ∧
      e.confirms check_aa906319a45d_12.conduct = .no ∧ e.refutes check_aa906319a45d_12.conduct = .yes) ∧
    (review check_aa906319a45d_12 e = .conflict ↔ eligible check_aa906319a45d_12 e ∧
      e.confirms check_aa906319a45d_12.conduct = .yes ∧ e.refutes check_aa906319a45d_12.conduct = .yes) :=
  outcomes check_aa906319a45d_12 e
example : tests check_aa906319a45d_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《松原市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e9a64860c2b
原文节选
第十九条（节选）　设置户外广告、牌匾的单位和个人，应当按照国家、省、市相关法律法规要求，按照批准的规定时限、外型尺寸、位置、内容、体量、数量以及效果图制作设置，确保安装牢固并承担安全责任。
应为事项正反记录核对
-/
def check_aa906319a45d_19 : Rule :=
  ⟨"设置户外广告、牌匾的单位和个人，", .duty, "按照国家、省、市相关法律法规要求，按照批准的规定时限、外型尺寸、位置、内容、体量、数量以及效果图制作设置，确保安装牢固并承担安全责任"⟩
theorem rule_aa906319a45d_19 (e : Evidence) :
    (review check_aa906319a45d_19 e = present check_aa906319a45d_19.mode ↔ eligible check_aa906319a45d_19 e ∧
      e.confirms check_aa906319a45d_19.conduct = .yes ∧ e.refutes check_aa906319a45d_19.conduct = .no) ∧
    (review check_aa906319a45d_19 e = absent check_aa906319a45d_19.mode ↔ eligible check_aa906319a45d_19 e ∧
      e.confirms check_aa906319a45d_19.conduct = .no ∧ e.refutes check_aa906319a45d_19.conduct = .yes) ∧
    (review check_aa906319a45d_19 e = .conflict ↔ eligible check_aa906319a45d_19 e ∧
      e.confirms check_aa906319a45d_19.conduct = .yes ∧ e.refutes check_aa906319a45d_19.conduct = .yes) :=
  outcomes check_aa906319a45d_19 e
example : tests check_aa906319a45d_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《松原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfc7e25314eb
原文节选
第二十三条（节选）　为保证管、线的安全使用需要修剪树木时，应当按照兼顾管线安全使用和树木正常生长的原则进行修剪。
应为事项正反记录核对
-/
def check_30543a89d603_23 : Rule :=
  ⟨"为保证管、线的安全使用需要修剪树木时，", .duty, "按照兼顾管线安全使用和树木正常生长的原则进行修剪"⟩
theorem rule_30543a89d603_23 (e : Evidence) :
    (review check_30543a89d603_23 e = present check_30543a89d603_23.mode ↔ eligible check_30543a89d603_23 e ∧
      e.confirms check_30543a89d603_23.conduct = .yes ∧ e.refutes check_30543a89d603_23.conduct = .no) ∧
    (review check_30543a89d603_23 e = absent check_30543a89d603_23.mode ↔ eligible check_30543a89d603_23 e ∧
      e.confirms check_30543a89d603_23.conduct = .no ∧ e.refutes check_30543a89d603_23.conduct = .yes) ∧
    (review check_30543a89d603_23 e = .conflict ↔ eligible check_30543a89d603_23 e ∧
      e.confirms check_30543a89d603_23.conduct = .yes ∧ e.refutes check_30543a89d603_23.conduct = .yes) :=
  outcomes check_30543a89d603_23 e
example : tests check_30543a89d603_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《松原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7b77feb34a3f
原文节选
第三条（节选）　文明行为促进工作应当坚持党委领导、政府实施、社会共建、全民参与，坚持法治和德治相结合，坚持重在养成、奖惩并举，打造开放包容、时尚活力、诚信敬业、和谐奋进的城市形象。
应为事项正反记录核对
-/
def check_6158e2e1cca6_3 : Rule :=
  ⟨"文明行为促进工作", .duty, "坚持党委领导、政府实施、社会共建、全民参与，坚持法治和德治相结合，坚持重在养成、奖惩并举，打造开放包容、时尚活力、诚信敬业、和谐奋进的城市形象"⟩
theorem rule_6158e2e1cca6_3 (e : Evidence) :
    (review check_6158e2e1cca6_3 e = present check_6158e2e1cca6_3.mode ↔ eligible check_6158e2e1cca6_3 e ∧
      e.confirms check_6158e2e1cca6_3.conduct = .yes ∧ e.refutes check_6158e2e1cca6_3.conduct = .no) ∧
    (review check_6158e2e1cca6_3 e = absent check_6158e2e1cca6_3.mode ↔ eligible check_6158e2e1cca6_3 e ∧
      e.confirms check_6158e2e1cca6_3.conduct = .no ∧ e.refutes check_6158e2e1cca6_3.conduct = .yes) ∧
    (review check_6158e2e1cca6_3 e = .conflict ↔ eligible check_6158e2e1cca6_3 e ∧
      e.confirms check_6158e2e1cca6_3.conduct = .yes ∧ e.refutes check_6158e2e1cca6_3.conduct = .yes) :=
  outcomes check_6158e2e1cca6_3 e
example : tests check_6158e2e1cca6_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
