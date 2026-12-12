import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《枣庄市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7b7890560e9
原文节选
第十五条（节选）　传统村落的保护内容包括：（一）村落的传统选址、格局、风貌以及自然景观等整体空间形态与环境；（二）文物古迹、历史建筑和传统建筑等；
列举前两项归类核对
-/
def check_0d3a89d2005b_15 : Rule :=
  ⟨"传统村落的保护内容包括", .member, "村落的传统选址、格局、风貌以及自然景观等整体空间形态与环境", "文物古迹、历史建筑和传统建筑等"⟩
theorem rule_0d3a89d2005b_15 (e : Evidence) (i : Position) :
    review check_0d3a89d2005b_15 e i = .listed ↔
    e.applies check_0d3a89d2005b_15 i (words check_0d3a89d2005b_15 i) = .yes ∧
    e.fact check_0d3a89d2005b_15 i (words check_0d3a89d2005b_15 i) = .yes :=
  positive_iff check_0d3a89d2005b_15 e i
example : tests check_0d3a89d2005b_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《枣庄市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742eb9afd67973
原文节选
第十七条（节选）　建设项目附属绿化工程竣工后，建设单位应当在明显位置公示以下内容：（一）绿化竣工时间、绿地率、绿地面积以及范围；（二）绿化设计、施工、监理单位名称；
列举前两项分别核对
-/
def check_51c709f4ad2e_17 : Rule :=
  ⟨"建设项目附属绿化工程竣工后，建设单位应当在明显位置公示以下内容", .must, "绿化竣工时间、绿地率、绿地面积以及范围", "绿化设计、施工、监理单位名称"⟩
theorem rule_51c709f4ad2e_17 (e : Evidence) (i : Position) :
    review check_51c709f4ad2e_17 e i = .fulfilled ↔
    e.applies check_51c709f4ad2e_17 i (words check_51c709f4ad2e_17 i) = .yes ∧
    e.fact check_51c709f4ad2e_17 i (words check_51c709f4ad2e_17 i) = .yes :=
  positive_iff check_51c709f4ad2e_17 e i
example : tests check_51c709f4ad2e_17 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《枣庄市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02381df2160f6
原文节选
第十一条（节选）　公民应当遵守家庭文明行为规范：（一）弘扬孝德文化，尊敬长辈，关心照料和看望问候老年人；（二）夫妻和睦，互敬互爱，勤俭持家，培育和传承良好家风；
列举前两项分别核对
-/
def check_47f0f1481999_11 : Rule :=
  ⟨"公民应当遵守家庭文明行为规范", .must, "弘扬孝德文化，尊敬长辈，关心照料和看望问候老年人", "夫妻和睦，互敬互爱，勤俭持家，培育和传承良好家风"⟩
theorem rule_47f0f1481999_11 (e : Evidence) (i : Position) :
    review check_47f0f1481999_11 e i = .fulfilled ↔
    e.applies check_47f0f1481999_11 i (words check_47f0f1481999_11 i) = .yes ∧
    e.fact check_47f0f1481999_11 i (words check_47f0f1481999_11 i) = .yes :=
  positive_iff check_47f0f1481999_11 e i
example : tests check_47f0f1481999_11 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《枣庄市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02381df2160f6
原文节选
第十二条（节选）　公民应当遵守旅游文明行为规范：（一）保护名胜古迹、文物和其他重要历史文化遗产，拍照摄像遵守相关规定；（二）尊重历史文化，尊重当地风俗习惯和宗教信仰，不侮辱、诋毁历史文化名人和英雄人物；
列举前两项分别核对
-/
def check_47f0f1481999_12 : Rule :=
  ⟨"公民应当遵守旅游文明行为规范", .must, "保护名胜古迹、文物和其他重要历史文化遗产，拍照摄像遵守相关规定", "尊重历史文化，尊重当地风俗习惯和宗教信仰，不侮辱、诋毁历史文化名人和英雄人物"⟩
theorem rule_47f0f1481999_12 (e : Evidence) (i : Position) :
    review check_47f0f1481999_12 e i = .fulfilled ↔
    e.applies check_47f0f1481999_12 i (words check_47f0f1481999_12 i) = .yes ∧
    e.fact check_47f0f1481999_12 i (words check_47f0f1481999_12 i) = .yes :=
  positive_iff check_47f0f1481999_12 e i
example : tests check_47f0f1481999_12 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《枣庄市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02381df2160f6
原文节选
第十三条（节选）　公民应当遵守商业文明行为规范：（一）诚信经营，公平交易，不欺诈、诱骗、误导或者强迫消费者消费，不制售假冒伪劣商品，不侵害消费者合法权益；（二）不占用人行道等公共场地，保持经营场所整洁卫生；
列举前两项分别核对
-/
def check_47f0f1481999_13 : Rule :=
  ⟨"公民应当遵守商业文明行为规范", .must, "诚信经营，公平交易，不欺诈、诱骗、误导或者强迫消费者消费，不制售假冒伪劣商品，不侵害消费者合法权益", "不占用人行道等公共场地，保持经营场所整洁卫生"⟩
theorem rule_47f0f1481999_13 (e : Evidence) (i : Position) :
    review check_47f0f1481999_13 e i = .fulfilled ↔
    e.applies check_47f0f1481999_13 i (words check_47f0f1481999_13 i) = .yes ∧
    e.fact check_47f0f1481999_13 i (words check_47f0f1481999_13 i) = .yes :=
  positive_iff check_47f0f1481999_13 e i
example : tests check_47f0f1481999_13 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《枣庄市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02381df2160f6
原文节选
第十四条（节选）　公民应当遵守乡风文明行为规范：（一）移风易俗，摒弃陋习，抵制低俗；（二）喜事新办，不铺张浪费，不相互攀比，不恶俗闹婚；
列举前两项分别核对
-/
def check_47f0f1481999_14 : Rule :=
  ⟨"公民应当遵守乡风文明行为规范", .must, "移风易俗，摒弃陋习，抵制低俗", "喜事新办，不铺张浪费，不相互攀比，不恶俗闹婚"⟩
theorem rule_47f0f1481999_14 (e : Evidence) (i : Position) :
    review check_47f0f1481999_14 e i = .fulfilled ↔
    e.applies check_47f0f1481999_14 i (words check_47f0f1481999_14 i) = .yes ∧
    e.fact check_47f0f1481999_14 i (words check_47f0f1481999_14 i) = .yes :=
  positive_iff check_47f0f1481999_14 e i
example : tests check_47f0f1481999_14 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《枣庄市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02381df2160f6
原文节选
第十五条（节选）　公民应当遵守生态环境文明行为规范：（一）节约水、电、燃油、天然气等资源，崇尚低碳、绿色生活方式；（二）节约粮食，适量点餐，杜绝浪费；
列举前两项分别核对
-/
def check_47f0f1481999_15 : Rule :=
  ⟨"公民应当遵守生态环境文明行为规范", .must, "节约水、电、燃油、天然气等资源，崇尚低碳、绿色生活方式", "节约粮食，适量点餐，杜绝浪费"⟩
theorem rule_47f0f1481999_15 (e : Evidence) (i : Position) :
    review check_47f0f1481999_15 e i = .fulfilled ↔
    e.applies check_47f0f1481999_15 i (words check_47f0f1481999_15 i) = .yes ∧
    e.fact check_47f0f1481999_15 i (words check_47f0f1481999_15 i) = .yes :=
  positive_iff check_47f0f1481999_15 e i
example : tests check_47f0f1481999_15 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《枣庄市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02381df2160f6
原文节选
第十六条（节选）　公民应当遵守网络文明行为规范：（一）不编造或者传播暴力、淫秽、虚假信息；（二）不编造或者传播侵害他人名誉、隐私等合法权益的信息；
列举前两项分别核对
-/
def check_47f0f1481999_16 : Rule :=
  ⟨"公民应当遵守网络文明行为规范", .must, "不编造或者传播暴力、淫秽、虚假信息", "不编造或者传播侵害他人名誉、隐私等合法权益的信息"⟩
theorem rule_47f0f1481999_16 (e : Evidence) (i : Position) :
    review check_47f0f1481999_16 e i = .fulfilled ↔
    e.applies check_47f0f1481999_16 i (words check_47f0f1481999_16 i) = .yes ∧
    e.fact check_47f0f1481999_16 i (words check_47f0f1481999_16 i) = .yes :=
  positive_iff check_47f0f1481999_16 e i
example : tests check_47f0f1481999_16 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
