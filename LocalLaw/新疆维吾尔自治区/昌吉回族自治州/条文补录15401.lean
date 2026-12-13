import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《昌吉回族自治州城乡人居环境绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc68a75920ff
原文节选
第十五条（节选）　乡镇、村庄居民点绿化率应当达到百分之三十以上，绿化指标应当符合下列要求:（一）符合条件的村庄主干道路两侧绿化总宽度不小于十二米，支路两侧总宽度不小于六米；（二）村庄居民点、庭院绿化应当以种植乔木为主，庭院种植株数不少于十株，其中经济林应当不低于百分之六十；（三）村庄内小游园绿化面积不小于百分之七十；（四）符合绿化条件的村庄周围五百米范围内应当建设村庄生态防护林。
连续编号分项核对·逐项要求的履行记录
-/
def check_858cca8d8c7f_15 : Rule :=
  ⟨"乡镇、村庄居民点绿化率应当达到百分之三十以上，绿化指标应当符合下列要求:", .duty, ["符合条件的村庄主干道路两侧绿化总宽度不小于十二米，支路两侧总宽度不小于六米", "村庄居民点、庭院绿化应当以种植乔木为主，庭院种植株数不少于十株，其中经济林应当不低于百分之六十", "村庄内小游园绿化面积不小于百分之七十", "符合绿化条件的村庄周围五百米范围内应当建设村庄生态防护林"]⟩
theorem rule_858cca8d8c7f_15 (e : Evidence) :
    confirmed check_858cca8d8c7f_15 e = true ↔ e.sameCase = true ∧ e.common check_858cca8d8c7f_15.head = .yes ∧
      (∃ s ∈ check_858cca8d8c7f_15.items, matched check_858cca8d8c7f_15 e s = true) ∧
      (requiresAll check_858cca8d8c7f_15.mode = true → ∀ s ∈ check_858cca8d8c7f_15.items, accounted check_858cca8d8c7f_15 e s = true) :=
  confirmed_iff check_858cca8d8c7f_15 e
set_option maxRecDepth 4096 in
example : tests check_858cca8d8c7f_15 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《昌吉回族自治州城乡人居环境绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc68a75920ff
原文节选
第二十五条（节选）　城乡人居环境绿化保护管理责任按照下列规定分工负责：（一）城市规划区的公园绿地、道路绿化、防护绿地、城市生态防护林等由城市绿化主管部门或者其委托的单位负责;（二）机关、团体、学校、企事业单位和其他社会组织的单位的附属绿地由本单位负责；（三）居住区绿地由业主、物业服务企业或者受委托的其他服务机构负责；无物业服务企业或者受委托的其他服务机构的，由居住区街道办事处代为管理；（四）以生产、经营林木为主的生产绿地，由权属人负责;（五）国道、省道、县道、乡道和农田防护林绿化由主管部门或者管理单位负责；（六）乡镇绿化由乡镇人民政府负责；（七）村庄绿化由村民委员会或者村集体经济组织负责；（八）其他绿地、零星树木，以及保护管理责任不清或者有争议的绿地、树木，由所在地人民政府确定的养护管理单位负责。
连续编号分项核对·列举事项的分项归属
-/
def check_858cca8d8c7f_25 : Rule :=
  ⟨"城乡人居环境绿化保护管理责任按照下列规定分工负责：", .candidate, ["城市规划区的公园绿地、道路绿化、防护绿地、城市生态防护林等由城市绿化主管部门或者其委托的单位负责", "机关、团体、学校、企事业单位和其他社会组织的单位的附属绿地由本单位负责", "居住区绿地由业主、物业服务企业或者受委托的其他服务机构负责；无物业服务企业或者受委托的其他服务机构的，由居住区街道办事处代为管理", "以生产、经营林木为主的生产绿地，由权属人负责", "国道、省道、县道、乡道和农田防护林绿化由主管部门或者管理单位负责", "乡镇绿化由乡镇人民政府负责", "村庄绿化由村民委员会或者村集体经济组织负责", "其他绿地、零星树木，以及保护管理责任不清或者有争议的绿地、树木，由所在地人民政府确定的养护管理单位负责"]⟩
theorem rule_858cca8d8c7f_25 (e : Evidence) :
    confirmed check_858cca8d8c7f_25 e = true ↔ e.sameCase = true ∧ e.common check_858cca8d8c7f_25.head = .yes ∧
      (∃ s ∈ check_858cca8d8c7f_25.items, matched check_858cca8d8c7f_25 e s = true) ∧
      (requiresAll check_858cca8d8c7f_25.mode = true → ∀ s ∈ check_858cca8d8c7f_25.items, accounted check_858cca8d8c7f_25 e s = true) :=
  confirmed_iff check_858cca8d8c7f_25 e
set_option maxRecDepth 4096 in
example : tests check_858cca8d8c7f_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《昌吉回族自治州城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ba74f43c0e2a
原文节选
第十六条（节选）　建筑施工现场应当符合以下规定：（一）设置硬质围挡、警示标志和施工公告牌等；（二）采取封闭、降尘、降噪等污染控制措施，及时清运建筑垃圾；（三）施工现场物料、机具等摆放整齐；（四）停工场地及时整理并作必要覆盖；（五）工程竣工后及时清理和平整场地；（六）法律法规的其他规定。
连续编号分项核对·逐项要求的履行记录
-/
def check_9c2b5acbd204_16 : Rule :=
  ⟨"建筑施工现场应当符合以下规定：", .duty, ["设置硬质围挡、警示标志和施工公告牌等", "采取封闭、降尘、降噪等污染控制措施，及时清运建筑垃圾", "施工现场物料、机具等摆放整齐", "停工场地及时整理并作必要覆盖", "工程竣工后及时清理和平整场地", "法律法规的其他规定"]⟩
theorem rule_9c2b5acbd204_16 (e : Evidence) :
    confirmed check_9c2b5acbd204_16 e = true ↔ e.sameCase = true ∧ e.common check_9c2b5acbd204_16.head = .yes ∧
      (∃ s ∈ check_9c2b5acbd204_16.items, matched check_9c2b5acbd204_16 e s = true) ∧
      (requiresAll check_9c2b5acbd204_16.mode = true → ∀ s ∈ check_9c2b5acbd204_16.items, accounted check_9c2b5acbd204_16 e s = true) :=
  confirmed_iff check_9c2b5acbd204_16 e
set_option maxRecDepth 4096 in
example : tests check_9c2b5acbd204_16 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《昌吉回族自治州居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197cefa52d847d7
原文节选
第三条（节选）　居家养老服务主要包括下列内容：（一）助餐、助浴、助洁、助行、代办、日间照料以及短期托养等生活服务；（二）体检、护理、康复、常见病和慢性病预防与干预、安宁疗护等医疗卫生服务；（三）关爱探访、情绪疏导、心理咨询等精神慰藉服务；（四）文化娱乐、体育健身、学习教育等文体服务；（五）普法宣传、法律咨询、法律援助、公证、调解等法律服务；（六）识骗防骗宣传、安全指导、紧急呼叫救援等服务；（七）国家、自治区规定的其他居家养老服务。
连续编号分项核对·列举事项的分项归属
-/
def check_9e806c429d3f_3 : Rule :=
  ⟨"居家养老服务主要包括下列内容：", .candidate, ["助餐、助浴、助洁、助行、代办、日间照料以及短期托养等生活服务", "体检、护理、康复、常见病和慢性病预防与干预、安宁疗护等医疗卫生服务", "关爱探访、情绪疏导、心理咨询等精神慰藉服务", "文化娱乐、体育健身、学习教育等文体服务", "普法宣传、法律咨询、法律援助、公证、调解等法律服务", "识骗防骗宣传、安全指导、紧急呼叫救援等服务", "国家、自治区规定的其他居家养老服务"]⟩
theorem rule_9e806c429d3f_3 (e : Evidence) :
    confirmed check_9e806c429d3f_3 e = true ↔ e.sameCase = true ∧ e.common check_9e806c429d3f_3.head = .yes ∧
      (∃ s ∈ check_9e806c429d3f_3.items, matched check_9e806c429d3f_3 e s = true) ∧
      (requiresAll check_9e806c429d3f_3.mode = true → ∀ s ∈ check_9e806c429d3f_3.items, accounted check_9e806c429d3f_3 e s = true) :=
  confirmed_iff check_9e806c429d3f_3 e
set_option maxRecDepth 4096 in
example : tests check_9e806c429d3f_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《昌吉回族自治州居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197cefa52d847d7
原文节选
第七条（节选）　乡（镇）人民政府、街道办事处履行下列职责：（一）统筹管理、规范使用产权属于乡镇、街道的区域养老服务中心；（二）指导村（居）民委员会居家养老服务工作；（三）协助有关部门进行老年人能力评估、服务质量评估等工作；（四）引导老年人参加基本医疗保险、长期护理保险等；（五）国家、自治区规定的其他职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_9e806c429d3f_7 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处履行下列职责：", .role, ["统筹管理、规范使用产权属于乡镇、街道的区域养老服务中心", "指导村（居）民委员会居家养老服务工作", "协助有关部门进行老年人能力评估、服务质量评估等工作", "引导老年人参加基本医疗保险、长期护理保险等", "国家、自治区规定的其他职责"]⟩
theorem rule_9e806c429d3f_7 (e : Evidence) :
    confirmed check_9e806c429d3f_7 e = true ↔ e.sameCase = true ∧ e.common check_9e806c429d3f_7.head = .yes ∧
      (∃ s ∈ check_9e806c429d3f_7.items, matched check_9e806c429d3f_7 e s = true) ∧
      (requiresAll check_9e806c429d3f_7.mode = true → ∀ s ∈ check_9e806c429d3f_7.items, accounted check_9e806c429d3f_7 e s = true) :=
  confirmed_iff check_9e806c429d3f_7 e
set_option maxRecDepth 4096 in
example : tests check_9e806c429d3f_7 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《昌吉回族自治州居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197cefa52d847d7
原文节选
第二十二条（节选）　州、县（市）人民政府应当建立养老服务从业人员培养、评价和激励机制，并开展下列工作：（一）组织开展居家养老服务从业人员职业技能培训；（二）对长期在家照顾特殊困难老年人的赡养人、扶养人，提供免费护理知识培训；（三）按规定开发居家养老服务政府公益性岗位；（四）组织开展护理人员技能竞赛，支持护理人员参加各类评选，推进职业道德教育和典型宣传，提升护理人员的职业荣誉感和社会认同感；（五）支持普通高等院校、职业技术院校和技工院校开设养老服务相关专业，可以通过助学、奖学、免除学费、委托培养等方式引导学生选择养老服务专业；（六）普通高等院校、职业技术院校和技工院校在校生、毕业生初次创办养老机构和养老服务组织的，按照规定给予自主创业补贴；毕业生从事养老服务工作的，给予入职奖励和补贴。
连续编号分项核对·列举事项的分项归属
-/
def check_9e806c429d3f_22 : Rule :=
  ⟨"州、县（市）人民政府应当建立养老服务从业人员培养、评价和激励机制，并开展下列工作：", .candidate, ["组织开展居家养老服务从业人员职业技能培训", "对长期在家照顾特殊困难老年人的赡养人、扶养人，提供免费护理知识培训", "按规定开发居家养老服务政府公益性岗位", "组织开展护理人员技能竞赛，支持护理人员参加各类评选，推进职业道德教育和典型宣传，提升护理人员的职业荣誉感和社会认同感", "支持普通高等院校、职业技术院校和技工院校开设养老服务相关专业，可以通过助学、奖学、免除学费、委托培养等方式引导学生选择养老服务专业", "普通高等院校、职业技术院校和技工院校在校生、毕业生初次创办养老机构和养老服务组织的，按照规定给予自主创业补贴；毕业生从事养老服务工作的，给予入职奖励和补贴"]⟩
theorem rule_9e806c429d3f_22 (e : Evidence) :
    confirmed check_9e806c429d3f_22 e = true ↔ e.sameCase = true ∧ e.common check_9e806c429d3f_22.head = .yes ∧
      (∃ s ∈ check_9e806c429d3f_22.items, matched check_9e806c429d3f_22 e s = true) ∧
      (requiresAll check_9e806c429d3f_22.mode = true → ∀ s ∈ check_9e806c429d3f_22.items, accounted check_9e806c429d3f_22 e s = true) :=
  confirmed_iff check_9e806c429d3f_22 e
set_option maxRecDepth 4096 in
example : tests check_9e806c429d3f_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《昌吉回族自治州居民燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181994cc0f401994ce8da1200b4
原文节选
第八条（节选）　液化石油气经营企业不得实施下列行为：（一）在燃气经营许可区域外经营；（二）向地下室、半地下室、高层建筑等不具备安全用气条件的场所供应瓶装燃气；（三）为无危险货物运输资质的车辆装载瓶装燃气；（四）法律法规、规章禁止实施的其他行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_2604c7f7ecb3_8 : Rule :=
  ⟨"液化石油气经营企业不得实施下列行为：", .prohibited, ["在燃气经营许可区域外经营", "向地下室、半地下室、高层建筑等不具备安全用气条件的场所供应瓶装燃气", "为无危险货物运输资质的车辆装载瓶装燃气", "法律法规、规章禁止实施的其他行为"]⟩
theorem rule_2604c7f7ecb3_8 (e : Evidence) :
    confirmed check_2604c7f7ecb3_8 e = true ↔ e.sameCase = true ∧ e.common check_2604c7f7ecb3_8.head = .yes ∧
      (∃ s ∈ check_2604c7f7ecb3_8.items, matched check_2604c7f7ecb3_8 e s = true) ∧
      (requiresAll check_2604c7f7ecb3_8.mode = true → ∀ s ∈ check_2604c7f7ecb3_8.items, accounted check_2604c7f7ecb3_8 e s = true) :=
  confirmed_iff check_2604c7f7ecb3_8 e
set_option maxRecDepth 4096 in
example : tests check_2604c7f7ecb3_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《昌吉回族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a9dc11ce562a
原文节选
第二十三条（节选）　违反本条例第十三条第七项规定，有下列情形之一的，由公安机关交通管理部门予以处罚：（一）驾驶摩托车未佩戴安全头盔的，处五十元罚款；（二）乘坐摩托车未佩戴安全头盔的，处警告或者二十元罚款；（三）骑行或者乘坐电动自行车未佩戴安全头盔的，处警告或者二十元罚款。
连续编号分项核对·择一事由的触发
-/
def check_99fc2cf806ac_23 : Rule :=
  ⟨"违反本条例第十三条第七项规定，有下列情形之一的，由公安机关交通管理部门予以处罚：", .reason, ["驾驶摩托车未佩戴安全头盔的，处五十元罚款", "乘坐摩托车未佩戴安全头盔的，处警告或者二十元罚款", "骑行或者乘坐电动自行车未佩戴安全头盔的，处警告或者二十元罚款"]⟩
theorem rule_99fc2cf806ac_23 (e : Evidence) :
    confirmed check_99fc2cf806ac_23 e = true ↔ e.sameCase = true ∧ e.common check_99fc2cf806ac_23.head = .yes ∧
      (∃ s ∈ check_99fc2cf806ac_23.items, matched check_99fc2cf806ac_23 e s = true) ∧
      (requiresAll check_99fc2cf806ac_23.mode = true → ∀ s ∈ check_99fc2cf806ac_23.items, accounted check_99fc2cf806ac_23 e s = true) :=
  confirmed_iff check_99fc2cf806ac_23 e
set_option maxRecDepth 4096 in
example : tests check_99fc2cf806ac_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
