import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《衡阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b870fac6b5b33
原文节选
第四十三条（节选）　向市人民代表大会及其常务委员会提出地方性法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_1085f4ddfce7_43 : Rule := ⟨"向市人民代表大会及其常务委员会提出地方性法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_1085f4ddfce7_43 (e : Evidence) :
    review check_1085f4ddfce7_43 e = .met ↔ fulfilled check_1085f4ddfce7_43 e :=
  met_iff check_1085f4ddfce7_43 e
example : tests check_1085f4ddfce7_43 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《衡阳市农作物秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01aa5f2c7771
原文节选
第十一条（节选）　市、县（市、区）人民政府农业农村主管部门应当会同发展和改革主管部门，根据本级国民经济和社会发展规划编制秸秆综合利用规划，报同级人民政府批准后实施，并向社会公布。
并列公开核对
-/
def check_d9b303518fd9_11 : Rule := ⟨"市、县（市、区）人民政府农业农村主管部门", "会同发展和改革主管部门，根据本级国民经济和社会发展规划编制秸秆综合利用规划，报同级人民政府批准后实施", .audience "向社会", "公布"⟩
theorem rule_d9b303518fd9_11 (e : Evidence) :
    review check_d9b303518fd9_11 e = .met ↔ fulfilled check_d9b303518fd9_11 e :=
  met_iff check_d9b303518fd9_11 e
example : tests check_d9b303518fd9_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《衡阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9775c700480
原文节选
第十九条（节选）　县（市、区）人民政府住房和城乡建设主管部门应当对农村建筑工匠免费提供专业技能和安全知识等培训，并建立农村建筑工匠数据库，
并列行为核对
-/
def check_200235256754_19 : Rule := ⟨"县（市、区）人民政府住房和城乡建设主管部门", "对农村建筑工匠免费提供专业技能和安全知识等培训", .none, "建立农村建筑工匠数据库"⟩
theorem rule_200235256754_19 (e : Evidence) :
    review check_200235256754_19 e = .met ↔ fulfilled check_200235256754_19 e :=
  met_iff check_200235256754_19 e
example : tests check_200235256754_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《衡阳市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185864b3fa41acc
原文节选
第十一条（节选）　市、县（市）、南岳区人民政府自然资源主管部门应当根据公共停车设施专项规划和年度建设计划，将停车设施建设用地纳入土地供应计划，并统筹地上地下空间，
并列行为核对
-/
def check_6354d1eb0403_11 : Rule := ⟨"市、县（市）、南岳区人民政府自然资源主管部门", "根据公共停车设施专项规划和年度建设计划，将停车设施建设用地纳入土地供应计划", .none, "统筹地上地下空间"⟩
theorem rule_6354d1eb0403_11 (e : Evidence) :
    review check_6354d1eb0403_11 e = .met ↔ fulfilled check_6354d1eb0403_11 e :=
  met_iff check_6354d1eb0403_11 e
example : tests check_6354d1eb0403_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《衡阳市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185864b3fa41acc
原文节选
第十六条（节选）　公共停车设施、向社会提供服务的专用停车设施建设应当符合城市停车设施建设相关标准和规范，按照规定设置无障碍停车泊位、电动汽车充电泊位，并配备行车诱导、视频监控、信息传输等设备。
并列行为核对
-/
def check_6354d1eb0403_16 : Rule := ⟨"公共停车设施、向社会提供服务的专用停车设施建设", "符合城市停车设施建设相关标准和规范，按照规定设置无障碍停车泊位、电动汽车充电泊位", .none, "配备行车诱导、视频监控、信息传输等设备"⟩
theorem rule_6354d1eb0403_16 (e : Evidence) :
    review check_6354d1eb0403_16 e = .met ↔ fulfilled check_6354d1eb0403_16 e :=
  met_iff check_6354d1eb0403_16 e
example : tests check_6354d1eb0403_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《衡阳市森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccd168abe12dc
原文节选
第十三条（节选）　县（市、区）人民政府应当根据本行政区域内森林火灾发生规律，规定森林防火期，并向社会公布。
并列公开核对
-/
def check_87b13c36a89b_13 : Rule := ⟨"县（市、区）人民政府", "根据本行政区域内森林火灾发生规律，规定森林防火期", .audience "向社会", "公布"⟩
theorem rule_87b13c36a89b_13 (e : Evidence) :
    review check_87b13c36a89b_13 e = .met ↔ fulfilled check_87b13c36a89b_13 e :=
  met_iff check_87b13c36a89b_13 e
example : tests check_87b13c36a89b_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《衡阳市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b6d8a8ab00df
原文节选
第四条（节选）　市、县（市、区）人民政府应当设立由政府行政首长为负责人的爱国卫生运动委员会（以下简称爱卫会），并在同级卫生健康部门设立爱卫会办公室，
并列行为核对
-/
def check_5f325bef89f7_4 : Rule := ⟨"市、县（市、区）人民政府", "设立由政府行政首长为负责人的爱国卫生运动委员会（以下简称爱卫会）", .none, "在同级卫生健康部门设立爱卫会办公室"⟩
theorem rule_5f325bef89f7_4 (e : Evidence) :
    review check_5f325bef89f7_4 e = .met ↔ fulfilled check_5f325bef89f7_4 e :=
  met_iff check_5f325bef89f7_4 e
example : tests check_5f325bef89f7_4 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《衡阳市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b6d8a8ab00df
原文节选
第八条（节选）　城市公共厕所建设应当布局合理，并设立明显标志，
并列行为核对
-/
def check_5f325bef89f7_8 : Rule := ⟨"城市公共厕所建设", "布局合理", .none, "设立明显标志"⟩
theorem rule_5f325bef89f7_8 (e : Evidence) :
    review check_5f325bef89f7_8 e = .met ↔ fulfilled check_5f325bef89f7_8 e :=
  met_iff check_5f325bef89f7_8 e
example : tests check_5f325bef89f7_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
