import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《郑州商代都城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd4105938bf
原文节选
第十二条（节选）　郑州商代都城遗址的保护对象包括：（一）遗址的历史风貌、自然环境；（二）城垣、宫殿区、窖藏坑、祭祀、墓葬、作坊、城市基础设施等遗址、遗迹；
列举前两项归类核对
-/
def check_842378fc4b13_12 : Rule :=
  ⟨"郑州商代都城遗址的保护对象包括", .member, "遗址的历史风貌、自然环境", "城垣、宫殿区、窖藏坑、祭祀、墓葬、作坊、城市基础设施等遗址、遗迹"⟩
theorem rule_842378fc4b13_12 (e : Evidence) (i : Position) :
    review check_842378fc4b13_12 e i = .listed ↔
    e.applies check_842378fc4b13_12 i (words check_842378fc4b13_12 i) = .yes ∧
    e.fact check_842378fc4b13_12 i (words check_842378fc4b13_12 i) = .yes :=
  positive_iff check_842378fc4b13_12 e i
example : tests check_842378fc4b13_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《郑州市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809a43311243
原文节选
第十九条（节选）　住房租赁企业、房地产经纪机构应当在经营场所、网络服务端依法公示以下信息：（一）营业执照；（二）开业信息；
列举前两项分别核对
-/
def check_607d4feb01b4_19 : Rule :=
  ⟨"住房租赁企业、房地产经纪机构应当在经营场所、网络服务端依法公示以下信息", .must, "营业执照", "开业信息"⟩
theorem rule_607d4feb01b4_19 (e : Evidence) (i : Position) :
    review check_607d4feb01b4_19 e i = .fulfilled ↔
    e.applies check_607d4feb01b4_19 i (words check_607d4feb01b4_19 i) = .yes ∧
    e.fact check_607d4feb01b4_19 i (words check_607d4feb01b4_19 i) = .yes :=
  positive_iff check_607d4feb01b4_19 e i
example : tests check_607d4feb01b4_19 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《郑州市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284851cf0760
原文节选
第七条（节选）　公路路政管理机构的主要职责：（一）宣传贯彻执行公路路政管理的法律、法规；（二）负责管理和保护公路、公路用地及公路设施；
列举前两项归类核对
-/
def check_af0f8ff53a8a_7 : Rule :=
  ⟨"公路路政管理机构的主要职责", .member, "宣传贯彻执行公路路政管理的法律、法规", "负责管理和保护公路、公路用地及公路设施"⟩
theorem rule_af0f8ff53a8a_7 (e : Evidence) (i : Position) :
    review check_af0f8ff53a8a_7 e i = .listed ↔
    e.applies check_af0f8ff53a8a_7 i (words check_af0f8ff53a8a_7 i) = .yes ∧
    e.fact check_af0f8ff53a8a_7 i (words check_af0f8ff53a8a_7 i) = .yes :=
  positive_iff check_af0f8ff53a8a_7 e i
example : tests check_af0f8ff53a8a_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《郑州市农村财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838d9737856
原文节选
第八条（节选）　农村财会人员的职责是：（一）遵守财经纪律，协助管好用好集体资产；（二）做好会计业务，搞好会计核算和分析；
列举前两项归类核对
-/
def check_ca8aee5d1914_8 : Rule :=
  ⟨"农村财会人员的职责是", .member, "遵守财经纪律，协助管好用好集体资产", "做好会计业务，搞好会计核算和分析"⟩
theorem rule_ca8aee5d1914_8 (e : Evidence) (i : Position) :
    review check_ca8aee5d1914_8 e i = .listed ↔
    e.applies check_ca8aee5d1914_8 i (words check_ca8aee5d1914_8 i) = .yes ∧
    e.fact check_ca8aee5d1914_8 i (words check_ca8aee5d1914_8 i) = .yes :=
  positive_iff check_ca8aee5d1914_8 e i
example : tests check_ca8aee5d1914_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《郑州市双槐树遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919b9aae062675
原文节选
第十四条（节选）　双槐树遗址的保护对象包括：（一）遗址的历史风貌、自然环境；（二）内壕、中壕、外壕以及壕外相关遗迹；
列举前两项归类核对
-/
def check_999762774db8_14 : Rule :=
  ⟨"双槐树遗址的保护对象包括", .member, "遗址的历史风貌、自然环境", "内壕、中壕、外壕以及壕外相关遗迹"⟩
theorem rule_999762774db8_14 (e : Evidence) (i : Position) :
    review check_999762774db8_14 e i = .listed ↔
    e.applies check_999762774db8_14 i (words check_999762774db8_14 i) = .yes ∧
    e.fact check_999762774db8_14 i (words check_999762774db8_14 i) = .yes :=
  positive_iff check_999762774db8_14 e i
example : tests check_999762774db8_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文节选
第十二条（节选）　立法规划和立法计划中的立法项目来源包括：（一）市人民代表大会代表提出的议案、建议；（二）有权提出地方性法规案的机关提出的立法建议项目；
列举前两项归类核对
-/
def check_c00845561029_12 : Rule :=
  ⟨"立法规划和立法计划中的立法项目来源包括", .member, "市人民代表大会代表提出的议案、建议", "有权提出地方性法规案的机关提出的立法建议项目"⟩
theorem rule_c00845561029_12 (e : Evidence) (i : Position) :
    review check_c00845561029_12 e i = .listed ↔
    e.applies check_c00845561029_12 i (words check_c00845561029_12 i) = .yes ∧
    e.fact check_c00845561029_12 i (words check_c00845561029_12 i) = .yes :=
  positive_iff check_c00845561029_12 e i
example : tests check_c00845561029_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《郑州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a63e028091a
原文节选
第三条（节选）　本条例所称城市更新，是指通过保护传承、整治提升、改建完善和拆除新建等方式，开展城市空间形态与功能的持续完善和优化调整的活动，主要包括：（一）以危旧房屋、老旧小区、城中村等为更新对象，提升居住品质的城市更新；（二）以低效的厂房、仓储、市场、楼宇、产业园区等建（构）筑物、闲置用地为更新对象，盘活低效资源的城市更新；
列举前两项归类核对
-/
def check_acfc08276f16_3 : Rule :=
  ⟨"本条例所称城市更新，是指通过保护传承、整治提升、改建完善和拆除新建等方式，开展城市空间形态与功能的持续完善和优化调整的活动，主要包括", .member, "以危旧房屋、老旧小区、城中村等为更新对象，提升居住品质的城市更新", "以低效的厂房、仓储、市场、楼宇、产业园区等建（构）筑物、闲置用地为更新对象，盘活低效资源的城市更新"⟩
theorem rule_acfc08276f16_3 (e : Evidence) (i : Position) :
    review check_acfc08276f16_3 e i = .listed ↔
    e.applies check_acfc08276f16_3 i (words check_acfc08276f16_3 i) = .yes ∧
    e.fact check_acfc08276f16_3 i (words check_acfc08276f16_3 i) = .yes :=
  positive_iff check_acfc08276f16_3 e i
example : tests check_acfc08276f16_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《郑州市嵩山历史建筑群保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c43e993f03ab
原文节选
第九条（节选）　嵩山历史建筑群的保护对象包括：（一）保护范围内的历史建筑物、构筑物、附属建筑物及其遗址；（二）历史建筑的附属文物；
列举前两项归类核对
-/
def check_77057484193a_9 : Rule :=
  ⟨"嵩山历史建筑群的保护对象包括", .member, "保护范围内的历史建筑物、构筑物、附属建筑物及其遗址", "历史建筑的附属文物"⟩
theorem rule_77057484193a_9 (e : Evidence) (i : Position) :
    review check_77057484193a_9 e i = .listed ↔
    e.applies check_77057484193a_9 i (words check_77057484193a_9 i) = .yes ∧
    e.fact check_77057484193a_9 i (words check_77057484193a_9 i) = .yes :=
  positive_iff check_77057484193a_9 e i
example : tests check_77057484193a_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《郑州市市区滨河公园建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ae062e75a5
原文节选
第六条（节选）　市滨河公园管理机构具体负责滨河公园的建设与管理，其主要职责是：（一）组织实施公园总体规划及各专项规划；（二）负责滨河公园设施的建设、维修、养护与管理；
列举前两项归类核对
-/
def check_2e5743afd033_6 : Rule :=
  ⟨"市滨河公园管理机构具体负责滨河公园的建设与管理，其主要职责是", .member, "组织实施公园总体规划及各专项规划", "负责滨河公园设施的建设、维修、养护与管理"⟩
theorem rule_2e5743afd033_6 (e : Evidence) (i : Position) :
    review check_2e5743afd033_6 e i = .listed ↔
    e.applies check_2e5743afd033_6 i (words check_2e5743afd033_6 i) = .yes ∧
    e.fact check_2e5743afd033_6 i (words check_2e5743afd033_6 i) = .yes :=
  positive_iff check_2e5743afd033_6 e i
example : tests check_2e5743afd033_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《郑州市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f13917d6
原文节选
第七条（节选）　市、县（市、区）人民政府教育督导机构的主要职责是：（一）制订教育督导计划和评估方案，并组织实施教育督导工作；（二）对本辖区贯彻执行教育法律、法规、规章的情况进行督导；
列举前两项归类核对
-/
def check_e4da6c259e93_7 : Rule :=
  ⟨"市、县（市、区）人民政府教育督导机构的主要职责是", .member, "制订教育督导计划和评估方案，并组织实施教育督导工作", "对本辖区贯彻执行教育法律、法规、规章的情况进行督导"⟩
theorem rule_e4da6c259e93_7 (e : Evidence) (i : Position) :
    review check_e4da6c259e93_7 e i = .listed ↔
    e.applies check_e4da6c259e93_7 i (words check_e4da6c259e93_7 i) = .yes ∧
    e.fact check_e4da6c259e93_7 i (words check_e4da6c259e93_7 i) = .yes :=
  positive_iff check_e4da6c259e93_7 e i
example : tests check_e4da6c259e93_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《郑州市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81af99581696
原文节选
第十七条（节选）　骨灰的处理方式包括：（一）平地深埋，不留坟头，不设墓碑；（二）存放于骨灰堂；
列举前两项归类核对
-/
def check_4793a41b5594_17 : Rule :=
  ⟨"骨灰的处理方式包括", .member, "平地深埋，不留坟头，不设墓碑", "存放于骨灰堂"⟩
theorem rule_4793a41b5594_17 (e : Evidence) (i : Position) :
    review check_4793a41b5594_17 e i = .listed ↔
    e.applies check_4793a41b5594_17 i (words check_4793a41b5594_17 i) = .yes ∧
    e.fact check_4793a41b5594_17 i (words check_4793a41b5594_17 i) = .yes :=
  positive_iff check_4793a41b5594_17 e i
example : tests check_4793a41b5594_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《郑州市生态林管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ad234f759b
原文节选
第三十二条（节选）　生态林建设、保护资金来源包括：（一）市、县（市）、区人民政府安排的财政预算资金；（二）国家、省财政拨付的专项资金；
列举前两项归类核对
-/
def check_ffd240a1b87f_32 : Rule :=
  ⟨"生态林建设、保护资金来源包括", .member, "市、县（市）、区人民政府安排的财政预算资金", "国家、省财政拨付的专项资金"⟩
theorem rule_ffd240a1b87f_32 (e : Evidence) (i : Position) :
    review check_ffd240a1b87f_32 e i = .listed ↔
    e.applies check_ffd240a1b87f_32 i (words check_ffd240a1b87f_32 i) = .yes ∧
    e.fact check_ffd240a1b87f_32 i (words check_ffd240a1b87f_32 i) = .yes :=
  positive_iff check_ffd240a1b87f_32 e i
example : tests check_ffd240a1b87f_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《郑州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851aade1165
原文节选
第二十三条（节选）　科普组织包括：（一）担负科普工作的学会、协会、研究会等科学技术社会团体；（二）企业科学技术协会、职工技术协会、乡（镇）科普协会和农村专业技术研究会等基层科学技术群众组织。
列举前两项归类核对
-/
def check_0ed205d25778_23 : Rule :=
  ⟨"科普组织包括", .member, "担负科普工作的学会、协会、研究会等科学技术社会团体", "企业科学技术协会、职工技术协会、乡（镇）科普协会和农村专业技术研究会等基层科学技术群众组织"⟩
theorem rule_0ed205d25778_23 (e : Evidence) (i : Position) :
    review check_0ed205d25778_23 e i = .listed ↔
    e.applies check_0ed205d25778_23 i (words check_0ed205d25778_23 i) = .yes ∧
    e.fact check_0ed205d25778_23 i (words check_0ed205d25778_23 i) = .yes :=
  positive_iff check_0ed205d25778_23 e i
example : tests check_0ed205d25778_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《郑州市郑韩故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c4416dd603d4
原文节选
第二十四条（节选）　郑韩故城遗址保护经费来源包括：（一）国家、省专项拨款；（二）郑州市财政补助经费；
列举前两项归类核对
-/
def check_bfe2488d6c84_24 : Rule :=
  ⟨"郑韩故城遗址保护经费来源包括", .member, "国家、省专项拨款", "郑州市财政补助经费"⟩
theorem rule_bfe2488d6c84_24 (e : Evidence) (i : Position) :
    review check_bfe2488d6c84_24 e i = .listed ↔
    e.applies check_bfe2488d6c84_24 i (words check_bfe2488d6c84_24 i) = .yes ∧
    e.fact check_bfe2488d6c84_24 i (words check_bfe2488d6c84_24 i) = .yes :=
  positive_iff check_bfe2488d6c84_24 e i
example : tests check_bfe2488d6c84_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
