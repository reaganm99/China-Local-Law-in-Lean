import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《延安市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16145df80043f
原文节选
第七条（节选）　农村集中供水规划应当符合国土空间总体规划，
规划方案核对
-/
def check_0f646405c291_7 : Rule := ⟨.planning, "农村集中供水规划", "符合", "国土空间总体规划", []⟩
theorem rule_0f646405c291_7 (e : Evidence) :
    review check_0f646405c291_7 e = .unmet ↔ gap check_0f646405c291_7 e :=
  gap_iff check_0f646405c291_7 e
example : tests check_0f646405c291_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《延安市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16145df80043f
原文节选
第十一条（节选）　工程使用的材料和设施，应当符合有关质量标准和涉水产品卫生安全评价要求。
规定要求核对
-/
def check_0f646405c291_11 : Rule := ⟨.provisions, "工程使用的材料和设施，", "符合", "有关质量标准和涉水产品卫生安全评价要求", []⟩
theorem rule_0f646405c291_11 (e : Evidence) :
    review check_0f646405c291_11 e = .unmet ↔ gap check_0f646405c291_11 e :=
  gap_iff check_0f646405c291_11 e
example : tests check_0f646405c291_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第六条（节选）　城市市容市貌规划建设应当符合城市总体规划和国家规定的城市容貌标准，
标准规范核对
-/
def check_acb4bdf41d93_6 : Rule := ⟨.technical, "城市市容市貌规划建设", "符合", "城市总体规划和国家规定的城市容貌标准", []⟩
theorem rule_acb4bdf41d93_6 (e : Evidence) :
    review check_acb4bdf41d93_6 e = .unmet ↔ gap check_acb4bdf41d93_6 e :=
  gap_iff check_acb4bdf41d93_6 e
example : tests check_acb4bdf41d93_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第十八条（节选）　城市道路上设置的公共汽车站牌、候车亭、报刊亭、邮政信箱（筒）、消防栓、照明设施、信号装置、道路铭牌以及线缆、标识等各类设施，应当符合城市容貌标准，
标准规范核对
-/
def check_acb4bdf41d93_18 : Rule := ⟨.technical, "城市道路上设置的公共汽车站牌、候车亭、报刊亭、邮政信箱（筒）、消防栓、照明设施、信号装置、道路铭牌以及线缆、标识等各类设施，", "符合", "城市容貌标准", []⟩
theorem rule_acb4bdf41d93_18 (e : Evidence) :
    review check_acb4bdf41d93_18 e = .unmet ↔ gap check_acb4bdf41d93_18 e :=
  gap_iff check_acb4bdf41d93_18 e
example : tests check_acb4bdf41d93_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第三十四条（节选）　设置户外广告应当符合规划要求，
规划方案核对
-/
def check_acb4bdf41d93_34 : Rule := ⟨.planning, "设置户外广告", "符合", "规划要求", []⟩
theorem rule_acb4bdf41d93_34 (e : Evidence) :
    review check_acb4bdf41d93_34 e = .unmet ↔ gap check_acb4bdf41d93_34 e :=
  gap_iff check_acb4bdf41d93_34 e
example : tests check_acb4bdf41d93_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《延安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd670eb9138db
原文节选
第四十八条（节选）　垃圾填埋场、污水处理厂的选址、建设和运行应当符合国家规定要求，
规定要求核对
-/
def check_9baf11b4df71_48 : Rule := ⟨.provisions, "垃圾填埋场、污水处理厂的选址、建设和运行", "符合", "国家规定要求", []⟩
theorem rule_9baf11b4df71_48 (e : Evidence) :
    review check_9baf11b4df71_48 e = .unmet ↔ gap check_9baf11b4df71_48 e :=
  gap_iff check_9baf11b4df71_48 e
example : tests check_9baf11b4df71_48 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《延安市延河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6714bc5357d
原文节选
第十九条（节选）　在河道设置入河排污口，应当符合水污染防治规划要求，
规划方案核对
-/
def check_58458c5574c3_19 : Rule := ⟨.planning, "在河道设置入河排污口，", "符合", "水污染防治规划要求", []⟩
theorem rule_58458c5574c3_19 (e : Evidence) :
    review check_58458c5574c3_19 e = .unmet ↔ gap check_58458c5574c3_19 e :=
  gap_iff check_58458c5574c3_19 e
example : tests check_58458c5574c3_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《延安市延河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6714bc5357d
原文节选
第二十八条（节选）　向水体排放污染物，应当符合污染物排放标准、重点污染物排放总量控制指标、排污许可管理和有关法律、法规、规章的要求。
规定要求核对
-/
def check_58458c5574c3_28 : Rule := ⟨.provisions, "向水体排放污染物，", "符合", "污染物排放标准、重点污染物排放总量控制指标、排污许可管理和有关法律、法规、规章的要求", []⟩
theorem rule_58458c5574c3_28 (e : Evidence) :
    review check_58458c5574c3_28 e = .unmet ↔ gap check_58458c5574c3_28 e :=
  gap_iff check_58458c5574c3_28 e
example : tests check_58458c5574c3_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《延安市苹果产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b21497aa361c1
原文节选
第三条（节选）　苹果产业高质量发展应当坚持党的领导、政府引导、市场主导、品牌引领、科技支撑、提质增效的原则，
并列原则核对
-/
def check_3cef652fa6bf_3 : Rule := ⟨.principles, "苹果产业高质量发展", "坚持", "党的领导", ["政府引导", "市场主导", "品牌引领", "科技支撑", "提质增效"]⟩
theorem rule_3cef652fa6bf_3 (e : Evidence) :
    review check_3cef652fa6bf_3 e = .unmet ↔ gap check_3cef652fa6bf_3 e :=
  gap_iff check_3cef652fa6bf_3 e
example : tests check_3cef652fa6bf_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《延安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ac6708b509c
原文节选
第九条（节选）　使用的设备、管材和计量器具，应当符合设计要求和国家规定的产品质量标准，
标准规范核对
-/
def check_670cafe70ca9_9 : Rule := ⟨.technical, "使用的设备、管材和计量器具，", "符合", "设计要求和国家规定的产品质量标准", []⟩
theorem rule_670cafe70ca9_9 (e : Evidence) :
    review check_670cafe70ca9_9 e = .unmet ↔ gap check_670cafe70ca9_9 e :=
  gap_iff check_670cafe70ca9_9 e
example : tests check_670cafe70ca9_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
