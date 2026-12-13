import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《长春市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8231d38b4
原文节选
第三条（节选）　本条例所称公共体育设施，是指由各级人民政府、社会力量投资或者使用体育彩票公益金建设的，向公众开放用于开展全民健身活动的公益性的体育场（馆、中心）、文体活动站、健身路径、健身公园等的建筑物、场地和设备。
本法规术语与完整定义的双向比对
-/
def check_a12901c45cbf_3 : Rule :=
  ⟨"公共体育设施", "由各级人民政府、社会力量投资或者使用体育彩票公益金建设的，向公众开放用于开展全民健身活动的公益性的体育场（馆、中心）、文体活动站、健身路径、健身公园等的建筑物、场地和设备"⟩
theorem rule_a12901c45cbf_3 (e : Review) :
    assess check_a12901c45cbf_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a12901c45cbf_3.term = .yes ∧
      ((e.description check_a12901c45cbf_3.meaning = .yes ∧ e.usage check_a12901c45cbf_3.term = .no) ∨
       (e.description check_a12901c45cbf_3.meaning = .no ∧ e.usage check_a12901c45cbf_3.term = .yes)) :=
  conflict_iff check_a12901c45cbf_3 e
example : tests check_a12901c45cbf_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《长春市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f059244a01d5
原文节选
第三十八条（节选）　本条例所称房地产中介服务，是指房地产咨询、房地产价格评估、房地产经纪等活动的总称。
本法规术语与完整定义的双向比对
-/
def check_264a0976f5e9_38 : Rule :=
  ⟨"房地产中介服务", "房地产咨询、房地产价格评估、房地产经纪等活动的总称"⟩
theorem rule_264a0976f5e9_38 (e : Review) :
    assess check_264a0976f5e9_38 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_264a0976f5e9_38.term = .yes ∧
      ((e.description check_264a0976f5e9_38.meaning = .yes ∧ e.usage check_264a0976f5e9_38.term = .no) ∨
       (e.description check_264a0976f5e9_38.meaning = .no ∧ e.usage check_264a0976f5e9_38.term = .yes)) :=
  conflict_iff check_264a0976f5e9_38 e
example : tests check_264a0976f5e9_38 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《长春市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b5abd64bb9
原文节选
第二条（节选）　本条例所称的少数民族是指本市行政区域内居住的由国家正式认定的除汉族以外的其他民族。
本法规术语与完整定义的双向比对
-/
def check_0f14257b68c7_2 : Rule :=
  ⟨"少数民族", "本市行政区域内居住的由国家正式认定的除汉族以外的其他民族"⟩
theorem rule_0f14257b68c7_2 (e : Review) :
    assess check_0f14257b68c7_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0f14257b68c7_2.term = .yes ∧
      ((e.description check_0f14257b68c7_2.meaning = .yes ∧ e.usage check_0f14257b68c7_2.term = .no) ∨
       (e.description check_0f14257b68c7_2.meaning = .no ∧ e.usage check_0f14257b68c7_2.term = .yes)) :=
  conflict_iff check_0f14257b68c7_2 e
example : tests check_0f14257b68c7_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文节选
第三条（节选）　本条例所称权利人，是指依法享有房屋所有权、房地产抵押权、地役权等房地产权利的自然人、法人和其他组织。
本法规术语与完整定义的双向比对
-/
def check_d00e61dcbfa1_3 : Rule :=
  ⟨"权利人", "依法享有房屋所有权、房地产抵押权、地役权等房地产权利的自然人、法人和其他组织"⟩
theorem rule_d00e61dcbfa1_3 (e : Review) :
    assess check_d00e61dcbfa1_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d00e61dcbfa1_3.term = .yes ∧
      ((e.description check_d00e61dcbfa1_3.meaning = .yes ∧ e.usage check_d00e61dcbfa1_3.term = .no) ∨
       (e.description check_d00e61dcbfa1_3.meaning = .no ∧ e.usage check_d00e61dcbfa1_3.term = .yes)) :=
  conflict_iff check_d00e61dcbfa1_3 e
example : tests check_d00e61dcbfa1_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《长春市档案安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef43eed1b2c32
原文节选
第十二条（节选）　本章所称的档案安全保护设施，是指为保护档案安全使用的档案馆舍、档案库房、装具、仪器、设备等。
本法规术语与完整定义的双向比对
-/
def check_9ee2f44c6a15_12 : Rule :=
  ⟨"档案安全保护设施", "为保护档案安全使用的档案馆舍、档案库房、装具、仪器、设备等"⟩
theorem rule_9ee2f44c6a15_12 (e : Review) :
    assess check_9ee2f44c6a15_12 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_9ee2f44c6a15_12.term = .yes ∧
      ((e.description check_9ee2f44c6a15_12.meaning = .yes ∧ e.usage check_9ee2f44c6a15_12.term = .no) ∨
       (e.description check_9ee2f44c6a15_12.meaning = .no ∧ e.usage check_9ee2f44c6a15_12.term = .yes)) :=
  conflict_iff check_9ee2f44c6a15_12 e
example : tests check_9ee2f44c6a15_12 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《长春市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188298650b17fa1
原文节选
第三条（节选）　本条例所称水资源是指地表水、地下水。
本法规术语与完整定义的双向比对
-/
def check_16ca5008cc00_3 : Rule :=
  ⟨"水资源", "地表水、地下水"⟩
theorem rule_16ca5008cc00_3 (e : Review) :
    assess check_16ca5008cc00_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_16ca5008cc00_3.term = .yes ∧
      ((e.description check_16ca5008cc00_3.meaning = .yes ∧ e.usage check_16ca5008cc00_3.term = .no) ∨
       (e.description check_16ca5008cc00_3.meaning = .no ∧ e.usage check_16ca5008cc00_3.term = .yes)) :=
  conflict_iff check_16ca5008cc00_3 e
example : tests check_16ca5008cc00_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《长春市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba3715e82820
原文节选
第三条（节选）　本条例所称家庭成员，是指配偶、子女（婚生子女、非婚生子女、养子女、继子女）、父母（生父母、养父母、继父母）、兄弟姐妹、祖父母、外祖父母、孙子女、外孙子女、公婆、儿媳、岳父母、女婿等亲属。
本法规术语与完整定义的双向比对
-/
def check_b285b05dbf89_3 : Rule :=
  ⟨"家庭成员", "配偶、子女（婚生子女、非婚生子女、养子女、继子女）、父母（生父母、养父母、继父母）、兄弟姐妹、祖父母、外祖父母、孙子女、外孙子女、公婆、儿媳、岳父母、女婿等亲属"⟩
theorem rule_b285b05dbf89_3 (e : Review) :
    assess check_b285b05dbf89_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_b285b05dbf89_3.term = .yes ∧
      ((e.description check_b285b05dbf89_3.meaning = .yes ∧ e.usage check_b285b05dbf89_3.term = .no) ∨
       (e.description check_b285b05dbf89_3.meaning = .no ∧ e.usage check_b285b05dbf89_3.term = .yes)) :=
  conflict_iff check_b285b05dbf89_3 e
example : tests check_b285b05dbf89_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
