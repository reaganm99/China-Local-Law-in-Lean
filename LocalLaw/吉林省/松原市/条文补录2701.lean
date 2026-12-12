import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《松原市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b9499b15c7
原文节选
第十六条（节选）　市、县（市、区）人民政府有关部门应当按照职责分工，对农村人居环境治理基础设施建设、运行、管护进行技术指导和监督检查。
遵照依据核对
-/
def check_9ba7285563b9_16 : Rule := ⟨"市、县（市、区）人民政府有关部门", .source, "按照", "职责分工", "对农村人居环境治理基础设施建设、运行、管护进行技术指导和监督检查"⟩
theorem rule_9ba7285563b9_16 (e : Evidence) :
    review check_9ba7285563b9_16 e = .met ↔ fulfilled check_9ba7285563b9_16 e :=
  met_iff check_9ba7285563b9_16 e
example : tests check_9ba7285563b9_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《松原市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163713dc6794566
原文节选
第七条（节选）　编制立法规划和年度立法计划，应当与立法项目库相衔接。
衔接关系核对
-/
def check_d308f6e77b95_7 : Rule := ⟨"编制立法规划和年度立法计划，", .relation, "与", "立法项目库", "相衔接"⟩
theorem rule_d308f6e77b95_7 (e : Evidence) :
    review check_d308f6e77b95_7 e = .met ↔ fulfilled check_d308f6e77b95_7 e :=
  met_iff check_d308f6e77b95_7 e
example : tests check_d308f6e77b95_7 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《松原市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163713dc6794566
原文节选
第三十三条（节选）　常务委员会会议审议法规案后，常务委员会法制工作机构应当根据常务委员会组成人员、有关专门委员会的审议意见以及各方面提出的意见，对法规草案提出修改建议。
遵照依据核对
-/
def check_d308f6e77b95_33 : Rule := ⟨"常务委员会会议审议法规案后，常务委员会法制工作机构", .source, "根据", "常务委员会组成人员、有关专门委员会的审议意见以及各方面提出的意见", "对法规草案提出修改建议"⟩
theorem rule_d308f6e77b95_33 (e : Evidence) :
    review check_d308f6e77b95_33 e = .met ↔ fulfilled check_d308f6e77b95_33 e :=
  met_iff check_d308f6e77b95_33 e
example : tests check_d308f6e77b95_33 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《松原市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a013adfc95181c
原文节选
第十一条（节选）　公园和广场内新建、改建、扩建建（构）筑物的体量、造型、高度、色彩，应当与周边景观、环境相协调。
协调关系核对
-/
def check_eabaa9c45c24_11 : Rule := ⟨"公园和广场内新建、改建、扩建建（构）筑物的体量、造型、高度、色彩，", .relation, "与", "周边景观、环境", "相协调"⟩
theorem rule_eabaa9c45c24_11 (e : Evidence) :
    review check_eabaa9c45c24_11 e = .met ↔ fulfilled check_eabaa9c45c24_11 e :=
  met_iff check_eabaa9c45c24_11 e
example : tests check_eabaa9c45c24_11 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《松原市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e9a64860c2b
原文节选
第二十三条（节选）　道路及其他公共场所的清扫保洁作业单位，应当按照作业规范和环境卫生质量标准，定时清扫，
遵照依据核对
-/
def check_aa906319a45d_23 : Rule := ⟨"道路及其他公共场所的清扫保洁作业单位，", .source, "按照", "作业规范和环境卫生质量标准", "定时清扫"⟩
theorem rule_aa906319a45d_23 (e : Evidence) :
    review check_aa906319a45d_23 e = .met ↔ fulfilled check_aa906319a45d_23 e :=
  met_iff check_aa906319a45d_23 e
example : tests check_aa906319a45d_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《松原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfc7e25314eb
原文节选
第十条（节选）　城市绿地系统规划应当根据当地的特点，科学利用地形、地貌、水体、植被和历史文化遗址等自然、人文条件，
遵照依据核对
-/
def check_30543a89d603_10 : Rule := ⟨"城市绿地系统规划", .source, "根据", "当地的特点", "科学利用地形、地貌、水体、植被和历史文化遗址等自然、人文条件"⟩
theorem rule_30543a89d603_10 (e : Evidence) :
    review check_30543a89d603_10 e = .met ↔ fulfilled check_30543a89d603_10 e :=
  met_iff check_30543a89d603_10 e
example : tests check_30543a89d603_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《松原市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166d21e60ab1037
原文节选
第十二条（节选）　饮用水水源的保护活动应当按批准的规划实施。
遵照依据核对
-/
def check_b01c60b5529a_12 : Rule := ⟨"饮用水水源的保护活动", .source, "按", "批准的规划", "实施"⟩
theorem rule_b01c60b5529a_12 (e : Evidence) :
    review check_b01c60b5529a_12 e = .met ↔ fulfilled check_b01c60b5529a_12 e :=
  met_iff check_b01c60b5529a_12 e
example : tests check_b01c60b5529a_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《松原市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166d21e60ab1037
原文节选
第三十六条（节选）　市、县（市、区）人民政府发展改革、国土资源、住房城乡建设、规划等部门应当根据土地利用总体规划、城乡总体规划，严格控制饮用水水源保护区内的规划用地和项目建设审批。
遵照依据核对
-/
def check_b01c60b5529a_36 : Rule := ⟨"市、县（市、区）人民政府发展改革、国土资源、住房城乡建设、规划等部门", .source, "根据", "土地利用总体规划、城乡总体规划", "严格控制饮用水水源保护区内的规划用地和项目建设审批"⟩
theorem rule_b01c60b5529a_36 (e : Evidence) :
    review check_b01c60b5529a_36 e = .met ↔ fulfilled check_b01c60b5529a_36 e :=
  met_iff check_b01c60b5529a_36 e
example : tests check_b01c60b5529a_36 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
