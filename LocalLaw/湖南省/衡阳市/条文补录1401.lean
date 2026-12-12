import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《衡阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9775c700480
原文节选
第九条（节选）　农村村民住房建设选址应当符合村庄规划，
规划方案核对
-/
def check_200235256754_9 : Rule := ⟨.planning, "农村村民住房建设选址", "符合", "村庄规划", []⟩
theorem rule_200235256754_9 (e : Evidence) :
    review check_200235256754_9 e = .unmet ↔ gap check_200235256754_9 e :=
  gap_iff check_200235256754_9 e
example : tests check_200235256754_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《衡阳市南岳区综合管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186715f81414dc6
原文节选
第十一条（节选）　进入古镇景区东街、西街、南街、御街、北支街的车辆应当遵守南岳区人民政府设立的通行时段规定，
规定要求核对
-/
def check_9713ae27cae4_11 : Rule := ⟨.provisions, "进入古镇景区东街、西街、南街、御街、北支街的车辆", "遵守", "南岳区人民政府设立的通行时段规定", []⟩
theorem rule_9713ae27cae4_11 (e : Evidence) :
    review check_9713ae27cae4_11 e = .unmet ↔ gap check_9713ae27cae4_11 e :=
  gap_iff check_9713ae27cae4_11 e
example : tests check_9713ae27cae4_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《衡阳市南岳区综合管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186715f81414dc6
原文节选
第十三条（节选）　风景名胜区内的餐饮、住宿、商品销售、摄影摄像等经营服务网点的设置，应当符合有关规划。
规划方案核对
-/
def check_9713ae27cae4_13 : Rule := ⟨.planning, "风景名胜区内的餐饮、住宿、商品销售、摄影摄像等经营服务网点的设置，", "符合", "有关规划", []⟩
theorem rule_9713ae27cae4_13 (e : Evidence) :
    review check_9713ae27cae4_13 e = .unmet ↔ gap check_9713ae27cae4_13 e :=
  gap_iff check_9713ae27cae4_13 e
example : tests check_9713ae27cae4_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《衡阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295fe46c36
原文节选
第二十九条（节选）　建筑工地施工、房屋门店装修、娱乐场所经营、商业促销、广场舞蹈等活动应当符合国家有关规定，
规定要求核对
-/
def check_756c57fa6d76_29 : Rule := ⟨.provisions, "建筑工地施工、房屋门店装修、娱乐场所经营、商业促销、广场舞蹈等活动", "符合", "国家有关规定", []⟩
theorem rule_756c57fa6d76_29 (e : Evidence) :
    review check_756c57fa6d76_29 e = .unmet ↔ gap check_756c57fa6d76_29 e :=
  gap_iff check_756c57fa6d76_29 e
example : tests check_756c57fa6d76_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
