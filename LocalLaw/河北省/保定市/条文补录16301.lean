import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《保定市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965
原文节选
第五十九条（节选）　本条例下列用语含义：（一）历史城区，是指城镇中能体现其历史发展过程或者某一发展时期风貌的地区，涵盖一般通称的古城区和老城区。本条例特指历史范围清楚、格局和风貌保存较为完整、需要保护的地区。（二）历史文化街区，是指经省人民政府核定公布的保存文物特别丰富、历史建筑集中成片、能够较完整和真实地体现传统格局和历史风貌，并具有一定规模的历史地段。
按引导语核对前两项的归属
-/
def check_58cdca8ade8f_59 : Rule :=
  ⟨"本条例下列用语含义", .member, "历史城区，是指城镇中能体现其历史发展过程或者某一发展时期风貌的地区，涵盖一般通称的古城区和老城区。本条例特指历史范围清楚、格局和风貌保存较为完整、需要保护的地区", "历史文化街区，是指经省人民政府核定公布的保存文物特别丰富、历史建筑集中成片、能够较完整和真实地体现传统格局和历史风貌，并具有一定规模的历史地段"⟩
theorem rule_58cdca8ade8f_59 (e : Evidence) (i : Position) :
    review check_58cdca8ade8f_59 e i = .listed ↔
    e.applies check_58cdca8ade8f_59 i (words check_58cdca8ade8f_59 i) = .yes ∧
    e.fact check_58cdca8ade8f_59 i (words check_58cdca8ade8f_59 i) = .yes :=
  positive_iff check_58cdca8ade8f_59 e i
example : tests check_58cdca8ade8f_59 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文节选
第三十三条（节选）　城市公共汽车客运企业应当按照有关标准以及市、县级人民政府交通运输主管部门的要求，在投入运营的车辆上配置以下相关服务设施和运营标识：（一）在规定位置公布运营线路图、线路票价；（二）在规定位置张贴统一制作的乘车规则和投诉电话；
按引导语核对前两项的归属
-/
def check_5d78b5f33c4b_33 : Rule :=
  ⟨"城市公共汽车客运企业应当按照有关标准以及市、县级人民政府交通运输主管部门的要求，在投入运营的车辆上配置以下相关服务设施和运营标识", .member, "在规定位置公布运营线路图、线路票价", "在规定位置张贴统一制作的乘车规则和投诉电话"⟩
theorem rule_5d78b5f33c4b_33 (e : Evidence) (i : Position) :
    review check_5d78b5f33c4b_33 e i = .listed ↔
    e.applies check_5d78b5f33c4b_33 i (words check_5d78b5f33c4b_33 i) = .yes ∧
    e.fact check_5d78b5f33c4b_33 i (words check_5d78b5f33c4b_33 i) = .yes :=
  positive_iff check_5d78b5f33c4b_33 e i
example : tests check_5d78b5f33c4b_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文节选
第四十九条（节选）　乘客应当遵守下列乘车规定：（一）不得将身体部位伸出窗外，不得吵闹、斗殴；（二）不得在车厢内饮酒、吸烟、随地吐痰、乞讨、乱扔废弃物或者向车外抛撒杂物；
按引导语核对前两项的归属
-/
def check_5d78b5f33c4b_49 : Rule :=
  ⟨"乘客应当遵守下列乘车规定", .member, "不得将身体部位伸出窗外，不得吵闹、斗殴", "不得在车厢内饮酒、吸烟、随地吐痰、乞讨、乱扔废弃物或者向车外抛撒杂物"⟩
theorem rule_5d78b5f33c4b_49 (e : Evidence) (i : Position) :
    review check_5d78b5f33c4b_49 e i = .listed ↔
    e.applies check_5d78b5f33c4b_49 i (words check_5d78b5f33c4b_49 i) = .yes ∧
    e.fact check_5d78b5f33c4b_49 i (words check_5d78b5f33c4b_49 i) = .yes :=
  positive_iff check_5d78b5f33c4b_49 e i
example : tests check_5d78b5f33c4b_49 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《保定市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92
原文节选
第四十八条（节选）　禁止下列损害城市绿化及设施的行为：（一）在绿地内采石、采砂、采土；（二）擅自占用绿化带，增设出入口；
按引导语核对前两项禁止事项
-/
def check_c0c1300d0bb2_48 : Rule :=
  ⟨"禁止下列损害城市绿化及设施的行为", .ban, "在绿地内采石、采砂、采土", "擅自占用绿化带，增设出入口"⟩
theorem rule_c0c1300d0bb2_48 (e : Evidence) (i : Position) :
    review check_c0c1300d0bb2_48 e i = .prohibited ↔
    e.applies check_c0c1300d0bb2_48 i (words check_c0c1300d0bb2_48 i) = .yes ∧
    e.fact check_c0c1300d0bb2_48 i (words check_c0c1300d0bb2_48 i) = .yes :=
  positive_iff check_c0c1300d0bb2_48 e i
example : tests check_c0c1300d0bb2_48 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《保定市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1
原文节选
第十二条（节选）　城市市容和环境卫生责任区的规范要求：（一）保持城市市容整洁，无占道经营、店外设摊、乱倒垃圾、乱堆乱放、乱拉乱挂、私搭乱建、乱泼污水、擅自占用绿地和损坏花草树木等行为；（二）保持环境卫生整洁，地面无暴露垃圾、粪便、渣土，无污水、积雪、污迹，按照规定设置环境卫生设施，并保持完好和整洁；
按引导语核对前两项的归属
-/
def check_85481e54e05b_12 : Rule :=
  ⟨"城市市容和环境卫生责任区的规范要求", .member, "保持城市市容整洁，无占道经营、店外设摊、乱倒垃圾、乱堆乱放、乱拉乱挂、私搭乱建、乱泼污水、擅自占用绿地和损坏花草树木等行为", "保持环境卫生整洁，地面无暴露垃圾、粪便、渣土，无污水、积雪、污迹，按照规定设置环境卫生设施，并保持完好和整洁"⟩
theorem rule_85481e54e05b_12 (e : Evidence) (i : Position) :
    review check_85481e54e05b_12 e i = .listed ↔
    e.applies check_85481e54e05b_12 i (words check_85481e54e05b_12 i) = .yes ∧
    e.fact check_85481e54e05b_12 i (words check_85481e54e05b_12 i) = .yes :=
  positive_iff check_85481e54e05b_12 e i
example : tests check_85481e54e05b_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《保定市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979b9e5f4d6314
原文节选
第四十三条（节选）　本条例中下列用语的含义：（一）城市体检评估，是指通过综合评价城市发展建设状况、有针对性制定对策措施，优化城市发展目标、补齐城市建设短板、解决“城市病”问题的一项基础性工作。（二）物业权利人，是指不动产所有权人、合法建造或者依法取得不动产但尚未办理不动产登记的单位和个人、承担城市公共空间和设施建设管理责任的单位以及其他可以依法被确定的单位或者个人。
按引导语核对前两项的归属
-/
def check_37a0abc9ece6_43 : Rule :=
  ⟨"本条例中下列用语的含义", .member, "城市体检评估，是指通过综合评价城市发展建设状况、有针对性制定对策措施，优化城市发展目标、补齐城市建设短板、解决“城市病”问题的一项基础性工作", "物业权利人，是指不动产所有权人、合法建造或者依法取得不动产但尚未办理不动产登记的单位和个人、承担城市公共空间和设施建设管理责任的单位以及其他可以依法被确定的单位或者个人"⟩
theorem rule_37a0abc9ece6_43 (e : Evidence) (i : Position) :
    review check_37a0abc9ece6_43 e i = .listed ↔
    e.applies check_37a0abc9ece6_43 i (words check_37a0abc9ece6_43 i) = .yes ∧
    e.fact check_37a0abc9ece6_43 i (words check_37a0abc9ece6_43 i) = .yes :=
  positive_iff check_37a0abc9ece6_43 e i
example : tests check_37a0abc9ece6_43 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《保定市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a156d87af83ee3
原文节选
第四十三条（节选）　本市各级人民政府、负有大气环境保护监督管理职责的部门、机构有下列行为之一的，对负有责任的领导人员和直接责任人员给予记过、记大过或者降级处分；造成严重后果的，给予撤职或者开除处分；构成犯罪的，依法追究刑事责任：（一）违反法律法规、主体功能区定位、生态环境保护规划等盲目决策，致使大气环境遭受破坏；（二）在职责范围内对严重大气污染事件处置不力导致严重后果；
按引导语核对前两项的归属
-/
def check_a1c784951de7_43 : Rule :=
  ⟨"本市各级人民政府、负有大气环境保护监督管理职责的部门、机构有下列行为之一的，对负有责任的领导人员和直接责任人员给予记过、记大过或者降级处分；造成严重后果的，给予撤职或者开除处分；构成犯罪的，依法追究刑事责任", .member, "违反法律法规、主体功能区定位、生态环境保护规划等盲目决策，致使大气环境遭受破坏", "在职责范围内对严重大气污染事件处置不力导致严重后果"⟩
theorem rule_a1c784951de7_43 (e : Evidence) (i : Position) :
    review check_a1c784951de7_43 e i = .listed ↔
    e.applies check_a1c784951de7_43 i (words check_a1c784951de7_43 i) = .yes ∧
    e.fact check_a1c784951de7_43 i (words check_a1c784951de7_43 i) = .yes :=
  positive_iff check_a1c784951de7_43 e i
example : tests check_a1c784951de7_43 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《保定市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00c7ea15259
原文节选
第二十一条（节选）　本市倡导和支持下列体现社会主义核心价值观，弘扬社会正气，展现时代新风的文明行为：（一）鼓励和支持公民见义勇为，在力所能及的范围内参加抢险救灾救人、制止违法犯罪行为；（二）弘扬奉献、友爱、互助、进步的志愿精神，鼓励和支持公民参加志愿服务活动，依法支持和发展各类志愿服务组织；
按引导语核对前两项的归属
-/
def check_2d968b67fcb9_21 : Rule :=
  ⟨"本市倡导和支持下列体现社会主义核心价值观，弘扬社会正气，展现时代新风的文明行为", .member, "鼓励和支持公民见义勇为，在力所能及的范围内参加抢险救灾救人、制止违法犯罪行为", "弘扬奉献、友爱、互助、进步的志愿精神，鼓励和支持公民参加志愿服务活动，依法支持和发展各类志愿服务组织"⟩
theorem rule_2d968b67fcb9_21 (e : Evidence) (i : Position) :
    review check_2d968b67fcb9_21 e i = .listed ↔
    e.applies check_2d968b67fcb9_21 i (words check_2d968b67fcb9_21 i) = .yes ∧
    e.fact check_2d968b67fcb9_21 i (words check_2d968b67fcb9_21 i) = .yes :=
  positive_iff check_2d968b67fcb9_21 e i
example : tests check_2d968b67fcb9_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《保定市清西陵保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e0ecf163bae
原文节选
第二十二条（节选）　违反本条例的，按照下列规定予以处理：（一）在文物本体上刻划、涂污或者以其他方式故意损坏的，由公安机关依照有关法律法规的规定予以处罚；（二）在古树名木上攀折、绑缚、刻划、钉挂的，由保定清西陵保护区管理委员会或者古树名木主管部门给予警告，责令停止侵害，根据古树名木保护级别处二百元以上一千元以下的罚款；
按引导语核对前两项的归属
-/
def check_4166e0b9b397_22 : Rule :=
  ⟨"违反本条例的，按照下列规定予以处理", .member, "在文物本体上刻划、涂污或者以其他方式故意损坏的，由公安机关依照有关法律法规的规定予以处罚", "在古树名木上攀折、绑缚、刻划、钉挂的，由保定清西陵保护区管理委员会或者古树名木主管部门给予警告，责令停止侵害，根据古树名木保护级别处二百元以上一千元以下的罚款"⟩
theorem rule_4166e0b9b397_22 (e : Evidence) (i : Position) :
    review check_4166e0b9b397_22 e i = .listed ↔
    e.applies check_4166e0b9b397_22 i (words check_4166e0b9b397_22 i) = .yes ∧
    e.fact check_4166e0b9b397_22 i (words check_4166e0b9b397_22 i) = .yes :=
  positive_iff check_4166e0b9b397_22 e i
example : tests check_4166e0b9b397_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
