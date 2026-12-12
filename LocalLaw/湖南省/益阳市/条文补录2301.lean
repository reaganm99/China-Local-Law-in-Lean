import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《益阳市中心城区资江两岸风貌管控若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b4b04974b2c7d
原文节选
第九条（节选）　中心城区资江两岸夜景照明应当贯彻厉行节约的原则，并符合风貌管控、文物保护和节能环保等方面的要求，
并列行为核对
-/
def check_f82e0f3bdfe6_9 : Rule := ⟨"中心城区资江两岸夜景照明", "贯彻厉行节约的原则", .none, "符合风貌管控、文物保护和节能环保等方面的要求"⟩
theorem rule_f82e0f3bdfe6_9 (e : Evidence) :
    review check_f82e0f3bdfe6_9 e = .met ↔ fulfilled check_f82e0f3bdfe6_9 e :=
  met_iff check_f82e0f3bdfe6_9 e
example : tests check_f82e0f3bdfe6_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《益阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d30fbbda2174d
原文节选
第十三条（节选）　农村村民申请建设住房，应当依法办理建设规划和建设用地审批手续，并严格按照批准的内容进行建设。
并列行为核对
-/
def check_22518f8f11f9_13 : Rule := ⟨"农村村民申请建设住房，", "依法办理建设规划和建设用地审批手续", .none, "严格按照批准的内容进行建设"⟩
theorem rule_22518f8f11f9_13 (e : Evidence) :
    review check_22518f8f11f9_13 e = .met ↔ fulfilled check_22518f8f11f9_13 e :=
  met_iff check_22518f8f11f9_13 e
example : tests check_22518f8f11f9_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《益阳市城市规划区山体水体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181867dc1c90186810030e9551f
原文节选
第十二条（节选）　市人民政府在批准市城市规划区山体水体保护规划前，应当先提请市人民代表大会常务委员会审议，对审议意见进行研究处理，并报告处理情况。
并列行为核对
-/
def check_0aa0c0866e5c_12 : Rule := ⟨"市人民政府在批准市城市规划区山体水体保护规划前，", "先提请市人民代表大会常务委员会审议，对审议意见进行研究处理", .none, "报告处理情况"⟩
theorem rule_0aa0c0866e5c_12 (e : Evidence) :
    review check_0aa0c0866e5c_12 e = .met ↔ fulfilled check_0aa0c0866e5c_12 e :=
  met_iff check_0aa0c0866e5c_12 e
example : tests check_0aa0c0866e5c_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《益阳市城市规划区山体水体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181867dc1c90186810030e9551f
原文节选
第二十二条（节选）　山体水体保护范围内经许可的建设项目，项目建设单位在施工时，应当严格保护施工场地周围的山体水体，并接受有关部门的监督。
并列行为核对
-/
def check_0aa0c0866e5c_22 : Rule := ⟨"山体水体保护范围内经许可的建设项目，项目建设单位在施工时，", "严格保护施工场地周围的山体水体", .none, "接受有关部门的监督"⟩
theorem rule_0aa0c0866e5c_22 (e : Evidence) :
    review check_0aa0c0866e5c_22 e = .met ↔ fulfilled check_0aa0c0866e5c_22 e :=
  met_iff check_0aa0c0866e5c_22 e
example : tests check_0aa0c0866e5c_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《益阳市安化黑茶文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161bb5a74930448
原文节选
第二十条（节选）　安化黑茶地理标志产品专用标志的使用单位，应当按照地理标志产品有关标准和管理规范加工制作安化黑茶，确保原料产地、加工工艺、场所、产品质量符合标准要求，并建立原料收购和产品生产、销售台账。
并列行为核对
-/
def check_7b9782f5cf34_20 : Rule := ⟨"安化黑茶地理标志产品专用标志的使用单位，", "按照地理标志产品有关标准和管理规范加工制作安化黑茶，确保原料产地、加工工艺、场所、产品质量符合标准要求", .none, "建立原料收购和产品生产、销售台账"⟩
theorem rule_7b9782f5cf34_20 (e : Evidence) :
    review check_7b9782f5cf34_20 e = .met ↔ fulfilled check_7b9782f5cf34_20 e :=
  met_iff check_7b9782f5cf34_20 e
example : tests check_7b9782f5cf34_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《益阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a1002957c5d
原文节选
第二十一条（节选）　施工便道应当进行硬化并做到无明显积尘。
并列行为核对
-/
def check_729396205fcc_21 : Rule := ⟨"施工便道", "进行硬化", .none, "做到无明显积尘"⟩
theorem rule_729396205fcc_21 (e : Evidence) :
    review check_729396205fcc_21 e = .met ↔ fulfilled check_729396205fcc_21 e :=
  met_iff check_729396205fcc_21 e
example : tests check_729396205fcc_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《益阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a1002957c5d
原文节选
第二十二条（节选）　从事石材加工等活动，应当设置封闭车间，并采取喷淋、洒水等防尘措施，
并列行为核对
-/
def check_729396205fcc_22 : Rule := ⟨"从事石材加工等活动，", "设置封闭车间", .none, "采取喷淋、洒水等防尘措施"⟩
theorem rule_729396205fcc_22 (e : Evidence) :
    review check_729396205fcc_22 e = .met ↔ fulfilled check_729396205fcc_22 e :=
  met_iff check_729396205fcc_22 e
example : tests check_729396205fcc_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《益阳市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfff862105d5
原文节选
第十二条（节选）　县（市、区）人民政府应当依法划定本行政区域畜禽、水产养殖禁养区，科学合理划定畜禽、水产养殖限养区和适养区，并向社会公布。
并列公开核对
-/
def check_dde632f7bb66_12 : Rule := ⟨"县（市、区）人民政府", "依法划定本行政区域畜禽、水产养殖禁养区，科学合理划定畜禽、水产养殖限养区和适养区", .audience "向社会", "公布"⟩
theorem rule_dde632f7bb66_12 (e : Evidence) :
    review check_dde632f7bb66_12 e = .met ↔ fulfilled check_dde632f7bb66_12 e :=
  met_iff check_dde632f7bb66_12 e
example : tests check_dde632f7bb66_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
