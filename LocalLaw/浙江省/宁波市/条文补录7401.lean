import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《宁波市中等职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bf8e32a6c
原文节选
第七条（节选）　台湾同胞、港澳同胞、海外侨胞以及国外人士与本市合作办学，按国家有关规定办理。
明列依据与办理记录核对
-/
def check_a89cd1c9031c_7 : Rule :=
  ⟨"台湾同胞、港澳同胞、海外侨胞以及国外人士与本市合作办学，", .record, .rule, "按国家有关规定", "办理"⟩
theorem rule_a89cd1c9031c_7 (e : Evidence) :
    review check_a89cd1c9031c_7 e = .matched ↔ confirmed check_a89cd1c9031c_7 e :=
  matched_iff check_a89cd1c9031c_7 e
example : tests check_a89cd1c9031c_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第十六条（节选）　业主的权利和义务，依照《中华人民共和国民法典》、国务院《物业管理条例》等法律、法规的规定执行。
明列依据与办理记录核对
-/
def check_b4d71d310d83_16 : Rule :=
  ⟨"业主的权利和义务，", .record, .rule, "依照《中华人民共和国民法典》、国务院《物业管理条例》等法律、法规的规定", "执行"⟩
theorem rule_b4d71d310d83_16 (e : Evidence) :
    review check_b4d71d310d83_16 e = .matched ↔ confirmed check_b4d71d310d83_16 e :=
  matched_iff check_b4d71d310d83_16 e
example : tests check_b4d71d310d83_16 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《宁波市余姚江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905e181b32358a
原文节选
第七条（节选）　余姚江不同区段的水功能保护区划定和保护标志设立，按照国家、省有关法律法规规定执行。
明列依据与办理记录核对
-/
def check_9ffaadf3ac04_7 : Rule :=
  ⟨"余姚江不同区段的水功能保护区划定和保护标志设立，", .record, .rule, "按照国家、省有关法律法规规定", "执行"⟩
theorem rule_9ffaadf3ac04_7 (e : Evidence) :
    review check_9ffaadf3ac04_7 e = .matched ↔ confirmed check_9ffaadf3ac04_7 e :=
  matched_iff check_9ffaadf3ac04_7 e
example : tests check_9ffaadf3ac04_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《宁波市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808eb884ad6
原文节选
第四条（节选）　电信管理等其他有关行政部门和履行公共管理职能的组织，依照《中华人民共和国电信条例》等有关法律、法规的规定，做好各自职责范围内的信息化工作。
明列依据与办理记录核对
-/
def check_ee8ab006d478_4 : Rule :=
  ⟨"电信管理等其他有关行政部门和履行公共管理职能的组织，", .record, .rule, "依照《中华人民共和国电信条例》等有关法律、法规的规定", "做好各自职责范围内的信息化工作"⟩
theorem rule_ee8ab006d478_4 (e : Evidence) :
    review check_ee8ab006d478_4 e = .matched ↔ confirmed check_ee8ab006d478_4 e :=
  matched_iff check_ee8ab006d478_4 e
example : tests check_ee8ab006d478_4 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《宁波市停车场规划建设和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cdccd2b3e
原文节选
第三十二条（节选）　住宅小区停车场的管理，依照《宁波市住宅小区物业管理条例》的相关规定执行。
明列依据与办理记录核对
-/
def check_26dac7a75827_32 : Rule :=
  ⟨"住宅小区停车场的管理，", .record, .rule, "依照《宁波市住宅小区物业管理条例》的相关规定", "执行"⟩
theorem rule_26dac7a75827_32 (e : Evidence) :
    review check_26dac7a75827_32 e = .matched ↔ confirmed check_26dac7a75827_32 e :=
  matched_iff check_26dac7a75827_32 e
example : tests check_26dac7a75827_32 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文节选
第二十二条（节选）　历史文化名城的具体申报条件和申请程序依照国家和省相关法规规定执行。
明列依据与办理记录核对
-/
def check_584f3ba643b1_22 : Rule :=
  ⟨"历史文化名城的具体申报条件和申请程序", .record, .rule, "依照国家和省相关法规规定", "执行"⟩
theorem rule_584f3ba643b1_22 (e : Evidence) :
    review check_584f3ba643b1_22 e = .matched ↔ confirmed check_584f3ba643b1_22 e :=
  matched_iff check_584f3ba643b1_22 e
example : tests check_584f3ba643b1_22 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文节选
第三十二条（节选）　国家和省历史文化名镇、名村的具体申报条件和申请程序依照国家和省相关法规规定执行。
明列依据与办理记录核对
-/
def check_584f3ba643b1_32 : Rule :=
  ⟨"国家和省历史文化名镇、名村的具体申报条件和申请程序", .record, .rule, "依照国家和省相关法规规定", "执行"⟩
theorem rule_584f3ba643b1_32 (e : Evidence) :
    review check_584f3ba643b1_32 e = .matched ↔ confirmed check_584f3ba643b1_32 e :=
  matched_iff check_584f3ba643b1_32 e
example : tests check_584f3ba643b1_32 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《宁波市地理信息资源管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301653220fc92014a
原文节选
第六条（节选）　市信息化主管部门和区县（市）人民政府确定的政务信息资源主管部门（以下统称政务信息资源主管部门）按照国家和省有关政务信息资源管理以及本条例的规定，做好地理信息资源管理工作。
明列依据与办理记录核对
-/
def check_e85c6ecd56fb_6 : Rule :=
  ⟨"市信息化主管部门和区县（市）人民政府确定的政务信息资源主管部门（以下统称政务信息资源主管部门）", .record, .rule, "按照国家和省有关政务信息资源管理以及本条例的规定", "做好地理信息资源管理工作"⟩
theorem rule_e85c6ecd56fb_6 (e : Evidence) :
    review check_e85c6ecd56fb_6 e = .matched ↔ confirmed check_e85c6ecd56fb_6 e :=
  matched_iff check_e85c6ecd56fb_6 e
example : tests check_e85c6ecd56fb_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《宁波市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046
原文节选
第二十六条（节选）　火电厂和其他高污染燃料使用单位以及钢铁、建材、石化、有色金属、化工等行业生产过程中排放含硫化物或者氮氧化物气体的，应当按照国家或者省有关规定，采取清洁烟气排放技术，
明列依据与办理记录核对
-/
def check_32273f68a95a_26 : Rule :=
  ⟨"火电厂和其他高污染燃料使用单位以及钢铁、建材、石化、有色金属、化工等行业生产过程中排放含硫化物或者氮氧化物气体的，", .duty, .rule, "按照国家或者省有关规定", "采取清洁烟气排放技术"⟩
theorem rule_32273f68a95a_26 (e : Evidence) :
    review check_32273f68a95a_26 e = .matched ↔ confirmed check_32273f68a95a_26 e :=
  matched_iff check_32273f68a95a_26 e
example : tests check_32273f68a95a_26 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《宁波市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808ba004ab5
原文节选
第二十六条（节选）　县（市）区教育行政部门和卫生行政部门分别对学前教育机构教师、卫生保健人员按照规定实行注册登记管理制度。
明列依据与办理记录核对
-/
def check_7fec29b3729d_26 : Rule :=
  ⟨"县（市）区教育行政部门和卫生行政部门分别对学前教育机构教师、卫生保健人员", .record, .rule, "按照规定", "实行注册登记管理制度"⟩
theorem rule_7fec29b3729d_26 (e : Evidence) :
    review check_7fec29b3729d_26 e = .matched ↔ confirmed check_7fec29b3729d_26 e :=
  matched_iff check_7fec29b3729d_26 e
example : tests check_7fec29b3729d_26 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《宁波市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808ba004ab5
原文节选
第三十二条（节选）　学前教育机构用水、用电、用气价格，按照居民生活用水、电、气的价格标准执行。
明列依据与办理记录核对
-/
def check_7fec29b3729d_32 : Rule :=
  ⟨"学前教育机构用水、用电、用气价格，", .record, .standard, "按照居民生活用水、电、气的价格标准", "执行"⟩
theorem rule_7fec29b3729d_32 (e : Evidence) :
    review check_7fec29b3729d_32 e = .matched ↔ confirmed check_7fec29b3729d_32 e :=
  matched_iff check_7fec29b3729d_32 e
example : tests check_7fec29b3729d_32 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《宁波市房地产中介服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c0d2c2a7c
原文节选
第二条（节选）　中介服务机构从事房地产价格评估业务的，按国家有关法律、法规的规定办理。
明列依据与办理记录核对
-/
def check_985123821291_2 : Rule :=
  ⟨"中介服务机构从事房地产价格评估业务的，", .record, .rule, "按国家有关法律、法规的规定", "办理"⟩
theorem rule_985123821291_2 (e : Evidence) :
    review check_985123821291_2 e = .matched ↔ confirmed check_985123821291_2 e :=
  matched_iff check_985123821291_2 e
example : tests check_985123821291_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《宁波市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de170062d0f0d
原文节选
第五条（节选）　督学任命或者聘任的条件、程序以及任期等有关事项，依照国家和省教育督导法律、法规的规定执行。
明列依据与办理记录核对
-/
def check_d3bba3643b31_5 : Rule :=
  ⟨"督学任命或者聘任的条件、程序以及任期等有关事项，", .record, .rule, "依照国家和省教育督导法律、法规的规定", "执行"⟩
theorem rule_d3bba3643b31_5 (e : Evidence) :
    review check_d3bba3643b31_5 e = .matched ↔ confirmed check_d3bba3643b31_5 e :=
  matched_iff check_d3bba3643b31_5 e
example : tests check_d3bba3643b31_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第四十一条（节选）　本市按照区域科技创新体系建设要求，统筹协调科技创新空间布局，
明列依据与办理记录核对
-/
def check_934c12544aa9_41 : Rule :=
  ⟨"本市", .record, .requirement, "按照区域科技创新体系建设要求", "统筹协调科技创新空间布局"⟩
theorem rule_934c12544aa9_41 (e : Evidence) :
    review check_934c12544aa9_41 e = .matched ↔ confirmed check_934c12544aa9_41 e :=
  matched_iff check_934c12544aa9_41 e
example : tests check_934c12544aa9_41 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《宁波市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fff421f25
原文节选
第三十九条（节选）　监护人的确定和变更、看护职责的具体履行以及监护人侵害被监护的精神障碍者的合法权益的责任承担，依照《中华人民共和国民法通则》的有关规定执行。
明列依据与办理记录核对
-/
def check_37398e1d1bef_39 : Rule :=
  ⟨"监护人的确定和变更、看护职责的具体履行以及监护人侵害被监护的精神障碍者的合法权益的责任承担，", .record, .rule, "依照《中华人民共和国民法通则》的有关规定", "执行"⟩
theorem rule_37398e1d1bef_39 (e : Evidence) :
    review check_37398e1d1bef_39 e = .matched ↔ confirmed check_37398e1d1bef_39 e :=
  matched_iff check_37398e1d1bef_39 e
example : tests check_37398e1d1bef_39 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《宁波市象山港海洋环境和渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808981b4a94
原文节选
第二十八条（节选）　市渔业行政主管部门根据象山港养殖容量和象山港保护规划，制定浅海、滩涂养殖专业规划。
明列依据与办理记录核对
-/
def check_28c97f0a803d_28 : Rule :=
  ⟨"市渔业行政主管部门", .record, .plan, "根据象山港养殖容量和象山港保护规划", "制定浅海、滩涂养殖专业规划"⟩
theorem rule_28c97f0a803d_28 (e : Evidence) :
    review check_28c97f0a803d_28 e = .matched ↔ confirmed check_28c97f0a803d_28 e :=
  matched_iff check_28c97f0a803d_28 e
example : tests check_28c97f0a803d_28 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《宁波市防洪条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f42cb482527
原文节选
第六条（节选）　甬江流域防洪规划由市水行政主管部门依据甬江流域综合规划，会同有关部门和有关区县（市）编制，
明列依据与办理记录核对
-/
def check_80df588a594a_6 : Rule :=
  ⟨"甬江流域防洪规划由市水行政主管部门", .record, .plan, "依据甬江流域综合规划", "会同有关部门和有关区县（市）编制"⟩
theorem rule_80df588a594a_6 (e : Evidence) :
    review check_80df588a594a_6 e = .matched ↔ confirmed check_80df588a594a_6 e :=
  matched_iff check_80df588a594a_6 e
example : tests check_80df588a594a_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《宁波杭州湾新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b674d4c4c
原文节选
第六条（节选）　按照法律、法规、规章和省人民政府有关规定，慈溪市城市管理行政执法部门在新区设置的派出机构，
明列依据与办理记录核对
-/
def check_434b2668630b_6 : Rule :=
  ⟨"", .record, .rule, "按照法律、法规、规章和省人民政府有关规定", "慈溪市城市管理行政执法部门在新区设置的派出机构"⟩
theorem rule_434b2668630b_6 (e : Evidence) :
    review check_434b2668630b_6 e = .matched ↔ confirmed check_434b2668630b_6 e :=
  matched_iff check_434b2668630b_6 e
example : tests check_434b2668630b_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
