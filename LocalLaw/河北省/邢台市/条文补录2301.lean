import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《邢台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e3abce54023
原文节选
第二十一条（节选）　养犬人应当承担犬只狂犬病免疫、电子标识、相关证件、管理服务费用和无害化处理费用，具体费用标准由市发改部门会同市财政部门核定并向社会公布。
并列公开核对
-/
def check_b4d157941a6c_21 : Rule := ⟨"养犬人", "承担犬只狂犬病免疫、电子标识、相关证件、管理服务费用和无害化处理费用，具体费用标准由市发改部门会同市财政部门核定", .audience "向社会", "公布"⟩
theorem rule_b4d157941a6c_21 (e : Evidence) :
    review check_b4d157941a6c_21 e = .met ↔ fulfilled check_b4d157941a6c_21 e :=
  met_iff check_b4d157941a6c_21 e
example : tests check_b4d157941a6c_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《邢台市古树名木保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3366a73e98
原文节选
第二十九条（节选）　市、县级人民政府古树名木主管部门在古树名木资源普查和补充调查中，应当同步开展古树名木后备资源调查，建立古树名木后备资源档案，并实行动态管理。
并列行为核对
-/
def check_5a1d8e80f35b_29 : Rule := ⟨"市、县级人民政府古树名木主管部门在古树名木资源普查和补充调查中，", "同步开展古树名木后备资源调查，建立古树名木后备资源档案", .none, "实行动态管理"⟩
theorem rule_5a1d8e80f35b_29 (e : Evidence) :
    review check_5a1d8e80f35b_29 e = .met ↔ fulfilled check_5a1d8e80f35b_29 e :=
  met_iff check_5a1d8e80f35b_29 e
example : tests check_5a1d8e80f35b_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《邢台市城乡生活垃圾处理一体化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688352e3d11988
原文节选
第三十条（节选）　鼓励单位和个人举报生活垃圾收集、运输、处置设施的建设、运营和污染排放中的违法行为，监管单位应当依法受理和查处，并公布查处结果。
并列行为核对
-/
def check_46c7c08395e7_30 : Rule := ⟨"鼓励单位和个人举报生活垃圾收集、运输、处置设施的建设、运营和污染排放中的违法行为，监管单位", "依法受理和查处", .none, "公布查处结果"⟩
theorem rule_46c7c08395e7_30 (e : Evidence) :
    review check_46c7c08395e7_30 e = .met ↔ fulfilled check_46c7c08395e7_30 e :=
  met_iff check_46c7c08395e7_30 e
example : tests check_46c7c08395e7_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《邢台市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f405b3a117f
原文节选
第七条（节选）　市、县级人民政府应当根据城市供热发展的需要，适时对供热热源、热网、换热站进行建设，并符合改善环境、节约能源和提高供热质量的要求。
并列行为核对
-/
def check_80c65d310abd_7 : Rule := ⟨"市、县级人民政府", "根据城市供热发展的需要，适时对供热热源、热网、换热站进行建设", .none, "符合改善环境、节约能源和提高供热质量的要求"⟩
theorem rule_80c65d310abd_7 (e : Evidence) :
    review check_80c65d310abd_7 e = .met ↔ fulfilled check_80c65d310abd_7 e :=
  met_iff check_80c65d310abd_7 e
example : tests check_80c65d310abd_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《邢台市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174670a67017467cf9922034a
原文节选
第十三条（节选）　城镇供水工程的勘察、设计、施工及监理，应当由具有相应资质的单位承担，并遵守国家有关技术标准和规范。
并列行为核对
-/
def check_70730fdfe497_13 : Rule := ⟨"城镇供水工程的勘察、设计、施工及监理，", "由具有相应资质的单位承担", .none, "遵守国家有关技术标准和规范"⟩
theorem rule_70730fdfe497_13 (e : Evidence) :
    review check_70730fdfe497_13 e = .met ↔ fulfilled check_70730fdfe497_13 e :=
  met_iff check_70730fdfe497_13 e
example : tests check_70730fdfe497_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《邢台市邢窑文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae594c3478ef
原文节选
第十四条（节选）　列入名录的陶瓷文化资源仍在生产、使用的，所有人、管理人和使用人应当建立生产、使用档案，合理利用，并采取有效保护措施，
并列行为核对
-/
def check_fe77a4f81f68_14 : Rule := ⟨"列入名录的陶瓷文化资源仍在生产、使用的，所有人、管理人和使用人", "建立生产、使用档案，合理利用", .none, "采取有效保护措施"⟩
theorem rule_fe77a4f81f68_14 (e : Evidence) :
    review check_fe77a4f81f68_14 e = .met ↔ fulfilled check_fe77a4f81f68_14 e :=
  met_iff check_fe77a4f81f68_14 e
example : tests check_fe77a4f81f68_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
