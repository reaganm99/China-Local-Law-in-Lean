import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《鄂州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281773dc5800
原文节选
第十四条（节选）　审批部门应当在其门户网站或者其他媒体上公开下列信息：（一）户外广告设置许可的条件、程序、期限；（二）户外广告设置申请表、临时户外广告设置申请表标准文本；
列举前两项分别核对
-/
def check_4cf09c1a358b_14 : Rule :=
  ⟨"审批部门应当在其门户网站或者其他媒体上公开下列信息", .must, "户外广告设置许可的条件、程序、期限", "户外广告设置申请表、临时户外广告设置申请表标准文本"⟩
theorem rule_4cf09c1a358b_14 (e : Evidence) (i : Position) :
    review check_4cf09c1a358b_14 e i = .fulfilled ↔
    e.applies check_4cf09c1a358b_14 i (words check_4cf09c1a358b_14 i) = .yes ∧
    e.fact check_4cf09c1a358b_14 i (words check_4cf09c1a358b_14 i) = .yes :=
  positive_iff check_4cf09c1a358b_14 e i
example : tests check_4cf09c1a358b_14 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《鄂州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830253f73ac
原文节选
第九条（节选）　公民应当遵守公共秩序文明行为规范：（一）等候服务时自觉排队，不随意插队；（二）开展广场舞、露天表演等活动，不产生超过规定排放标准的噪声，施工不噪声扰民；
列举前两项分别核对
-/
def check_abfb1bdaf2ed_9 : Rule :=
  ⟨"公民应当遵守公共秩序文明行为规范", .must, "等候服务时自觉排队，不随意插队", "开展广场舞、露天表演等活动，不产生超过规定排放标准的噪声，施工不噪声扰民"⟩
theorem rule_abfb1bdaf2ed_9 (e : Evidence) (i : Position) :
    review check_abfb1bdaf2ed_9 e i = .fulfilled ↔
    e.applies check_abfb1bdaf2ed_9 i (words check_abfb1bdaf2ed_9 i) = .yes ∧
    e.fact check_abfb1bdaf2ed_9 i (words check_abfb1bdaf2ed_9 i) = .yes :=
  positive_iff check_abfb1bdaf2ed_9 e i
example : tests check_abfb1bdaf2ed_9 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《鄂州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830253f73ac
原文节选
第十条（节选）　公民应当遵守公共交通安全文明行为规范：（一）驾驶和乘坐机动车按照规定使用安全带，驾驶和乘坐摩托车、电动车戴安全头盔；（二）驾驶机动车不使用手持电话，不浏览电子设备，不违反规定使用远光灯、鸣笛；
列举前两项分别核对
-/
def check_abfb1bdaf2ed_10 : Rule :=
  ⟨"公民应当遵守公共交通安全文明行为规范", .must, "驾驶和乘坐机动车按照规定使用安全带，驾驶和乘坐摩托车、电动车戴安全头盔", "驾驶机动车不使用手持电话，不浏览电子设备，不违反规定使用远光灯、鸣笛"⟩
theorem rule_abfb1bdaf2ed_10 (e : Evidence) (i : Position) :
    review check_abfb1bdaf2ed_10 e i = .fulfilled ↔
    e.applies check_abfb1bdaf2ed_10 i (words check_abfb1bdaf2ed_10 i) = .yes ∧
    e.fact check_abfb1bdaf2ed_10 i (words check_abfb1bdaf2ed_10 i) = .yes :=
  positive_iff check_abfb1bdaf2ed_10 e i
example : tests check_abfb1bdaf2ed_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《鄂州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830253f73ac
原文节选
第十一条（节选）　公民应当遵守公共资源保护文明行为规范：（一）不向湖泊、河流、水库等水体扔掷、倾倒垃圾，排放污水；（二）不露天燃烧废弃物、秸秆等污染空气；
列举前两项分别核对
-/
def check_abfb1bdaf2ed_11 : Rule :=
  ⟨"公民应当遵守公共资源保护文明行为规范", .must, "不向湖泊、河流、水库等水体扔掷、倾倒垃圾，排放污水", "不露天燃烧废弃物、秸秆等污染空气"⟩
theorem rule_abfb1bdaf2ed_11 (e : Evidence) (i : Position) :
    review check_abfb1bdaf2ed_11 e i = .fulfilled ↔
    e.applies check_abfb1bdaf2ed_11 i (words check_abfb1bdaf2ed_11 i) = .yes ∧
    e.fact check_abfb1bdaf2ed_11 i (words check_abfb1bdaf2ed_11 i) = .yes :=
  positive_iff check_abfb1bdaf2ed_11 e i
example : tests check_abfb1bdaf2ed_11 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
