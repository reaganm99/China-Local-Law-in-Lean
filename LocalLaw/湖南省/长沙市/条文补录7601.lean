import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《岳麓山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06017026a37e5
原文节选
第二十五条（节选）　风景名胜区内建设工程的绿地率应当达到风景名胜区规划的要求。
正向行为及其限定核对
-/
def check_b07c18552faf_25 : Rule :=
  ⟨"风景名胜区内建设工程的绿地率", .duty, none, "达到", "风景名胜区规划的要求"⟩
theorem rule_b07c18552faf_25 (e : Evidence) :
    review check_b07c18552faf_25 e = .fulfilled ∨ review check_b07c18552faf_25 e = .exercised ∨
      review check_b07c18552faf_25 e = .prohibited ↔ occurred check_b07c18552faf_25 e :=
  event_iff check_b07c18552faf_25 e
example : tests check_b07c18552faf_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长沙市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67
原文节选
第五十条（节选）　地方性法规草案与其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_d3f3ca786257_50 : Rule :=
  ⟨"地方性法规草案与其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_d3f3ca786257_50 (e : Evidence) :
    review check_d3f3ca786257_50 e = .fulfilled ∨ review check_d3f3ca786257_50 e = .exercised ∨
      review check_d3f3ca786257_50 e = .prohibited ↔ occurred check_d3f3ca786257_50 e :=
  event_iff check_d3f3ca786257_50 e
example : tests check_d3f3ca786257_50 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长沙市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a43dba384ee5
原文节选
第二十二条（节选）　市、县（市、区）人民政府以及有关部门应当适应会展经济新业态、新模式、新场景的发展特点，
正向行为及其限定核对
-/
def check_3f2aa6336533_22 : Rule :=
  ⟨"市、县（市、区）人民政府以及有关部门", .duty, none, "适应", "会展经济新业态、新模式、新场景的发展特点"⟩
theorem rule_3f2aa6336533_22 (e : Evidence) :
    review check_3f2aa6336533_22 e = .fulfilled ∨ review check_3f2aa6336533_22 e = .exercised ∨
      review check_3f2aa6336533_22 e = .prohibited ↔ occurred check_3f2aa6336533_22 e :=
  event_iff check_3f2aa6336533_22 e
example : tests check_3f2aa6336533_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长沙市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a43dba384ee5
原文节选
第二十三条（节选）　会展活动的名称、标识、主题等应当符合国家和本省、市有关规定，
正向行为及其限定核对
-/
def check_3f2aa6336533_23 : Rule :=
  ⟨"会展活动的名称、标识、主题等", .duty, none, "符合", "国家和本省、市有关规定"⟩
theorem rule_3f2aa6336533_23 (e : Evidence) :
    review check_3f2aa6336533_23 e = .fulfilled ∨ review check_3f2aa6336533_23 e = .exercised ∨
      review check_3f2aa6336533_23 e = .prohibited ↔ occurred check_3f2aa6336533_23 e :=
  event_iff check_3f2aa6336533_23 e
example : tests check_3f2aa6336533_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长沙市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821af82637c
原文节选
第二十六条（节选）　在公布的文物埋藏区内进行工程建设，建设单位应当事先报请市文化行政管理部门组织考古调查、勘探或者发掘，
正向行为及其限定核对
-/
def check_8cd18d6a2722_26 : Rule :=
  ⟨"在公布的文物埋藏区内进行工程建设，建设单位", .duty, (some "事先"), "报请", "市文化行政管理部门组织考古调查、勘探或者发掘"⟩
theorem rule_8cd18d6a2722_26 (e : Evidence) :
    review check_8cd18d6a2722_26 e = .fulfilled ∨ review check_8cd18d6a2722_26 e = .exercised ∨
      review check_8cd18d6a2722_26 e = .prohibited ↔ occurred check_8cd18d6a2722_26 e :=
  event_iff check_8cd18d6a2722_26 e
example : tests check_8cd18d6a2722_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《长沙市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eed8f6051
原文节选
第二十条（节选）　城市建设档案馆应当加强信息化建设,采用数字化信息管理技术,整合城乡建设档案信息资源,形成城乡建设档案信息网络,加强与综合档案馆的业务联系和信息沟通,实现档案信息共享,依法为社会提供服务。
正向行为及其限定核对
-/
def check_f9d79e449f34_20 : Rule :=
  ⟨"城市建设档案馆", .duty, none, "加强", "信息化建设,采用数字化信息管理技术,整合城乡建设档案信息资源,形成城乡建设档案信息网络,加强与综合档案馆的业务联系和信息沟通,实现档案信息共享,依法为社会提供服务"⟩
theorem rule_f9d79e449f34_20 (e : Evidence) :
    review check_f9d79e449f34_20 e = .fulfilled ∨ review check_f9d79e449f34_20 e = .exercised ∨
      review check_f9d79e449f34_20 e = .prohibited ↔ occurred check_f9d79e449f34_20 e :=
  event_iff check_f9d79e449f34_20 e
example : tests check_f9d79e449f34_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长沙市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eed8f6051
原文节选
第二十六条（节选）　市、县(市)档案行政主管部门应当采取定期检查或者抽查等方式对城乡建设档案的接收、收集、整理、保管和提供利用进行监督、检查,保障城乡建设档案的有效保护和利用。
正向行为及其限定核对
-/
def check_f9d79e449f34_26 : Rule :=
  ⟨"市、县(市)档案行政主管部门", .duty, none, "采取", "定期检查或者抽查等方式对城乡建设档案的接收、收集、整理、保管和提供利用进行监督、检查,保障城乡建设档案的有效保护和利用"⟩
theorem rule_f9d79e449f34_26 (e : Evidence) :
    review check_f9d79e449f34_26 e = .fulfilled ∨ review check_f9d79e449f34_26 e = .exercised ∨
      review check_f9d79e449f34_26 e = .prohibited ↔ occurred check_f9d79e449f34_26 e :=
  event_iff check_f9d79e449f34_26 e
example : tests check_f9d79e449f34_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长沙市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a45045ff6d3c
原文节选
第十一条（节选）　城市公共供水工程、自建设施供水工程的建设应当采用符合国家质量技术标准的设备、材料和配件，
正向行为及其限定核对
-/
def check_d905177eea96_11 : Rule :=
  ⟨"城市公共供水工程、自建设施供水工程的建设", .duty, none, "采用", "符合国家质量技术标准的设备、材料和配件"⟩
theorem rule_d905177eea96_11 (e : Evidence) :
    review check_d905177eea96_11 e = .fulfilled ∨ review check_d905177eea96_11 e = .exercised ∨
      review check_d905177eea96_11 e = .prohibited ↔ occurred check_d905177eea96_11 e :=
  event_iff check_d905177eea96_11 e
example : tests check_d905177eea96_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长沙市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a45045ff6d3c
原文节选
第四十二条（节选）　工业用水应当采用先进技术、工艺和设备，
正向行为及其限定核对
-/
def check_d905177eea96_42 : Rule :=
  ⟨"工业用水", .duty, none, "采用", "先进技术、工艺和设备"⟩
theorem rule_d905177eea96_42 (e : Evidence) :
    review check_d905177eea96_42 e = .fulfilled ∨ review check_d905177eea96_42 e = .exercised ∨
      review check_d905177eea96_42 e = .prohibited ↔ occurred check_d905177eea96_42 e :=
  event_iff check_d905177eea96_42 e
example : tests check_d905177eea96_42 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文节选
第五条（节选）　对优质服务、拾金不昧、助人为乐、救死扶伤、见义勇为等方面表现突出的公共客运经营者及其从业人员、乘车人，应当给予表彰和奖励。
正向行为及其限定核对
-/
def check_186f49e2f736_5 : Rule :=
  ⟨"对优质服务、拾金不昧、助人为乐、救死扶伤、见义勇为等方面表现突出的公共客运经营者及其从业人员、乘车人，", .duty, none, "给予", "表彰和奖励"⟩
theorem rule_186f49e2f736_5 (e : Evidence) :
    review check_186f49e2f736_5 e = .fulfilled ∨ review check_186f49e2f736_5 e = .exercised ∨
      review check_186f49e2f736_5 e = .prohibited ↔ occurred check_186f49e2f736_5 e :=
  event_iff check_186f49e2f736_5 e
example : tests check_186f49e2f736_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文节选
第二十条（节选）　从事公共汽车客运经营的经营者应当依法取得公共客运主管部门颁发的线路经营许可证。
正向行为及其限定核对
-/
def check_186f49e2f736_20 : Rule :=
  ⟨"从事公共汽车客运经营的经营者", .duty, (some "依法"), "取得", "公共客运主管部门颁发的线路经营许可证"⟩
theorem rule_186f49e2f736_20 (e : Evidence) :
    review check_186f49e2f736_20 e = .fulfilled ∨ review check_186f49e2f736_20 e = .exercised ∨
      review check_186f49e2f736_20 e = .prohibited ↔ occurred check_186f49e2f736_20 e :=
  event_iff check_186f49e2f736_20 e
example : tests check_186f49e2f736_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文节选
第四十二条（节选）　对承担规定的社会公益的公共客运经营者，市人民政府应当给予适当补偿。
正向行为及其限定核对
-/
def check_186f49e2f736_42 : Rule :=
  ⟨"对承担规定的社会公益的公共客运经营者，市人民政府", .duty, none, "给予", "适当补偿"⟩
theorem rule_186f49e2f736_42 (e : Evidence) :
    review check_186f49e2f736_42 e = .fulfilled ∨ review check_186f49e2f736_42 e = .exercised ∨
      review check_186f49e2f736_42 e = .prohibited ↔ occurred check_186f49e2f736_42 e :=
  event_iff check_186f49e2f736_42 e
example : tests check_186f49e2f736_42 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长沙市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2448ea7a6b
原文节选
第十三条（节选）　承担地下管线工程测绘、勘察、设计、施工、监理的单位应当取得国家规定的相应资质。
正向行为及其限定核对
-/
def check_526bc4b7236d_13 : Rule :=
  ⟨"承担地下管线工程测绘、勘察、设计、施工、监理的单位", .duty, none, "取得", "国家规定的相应资质"⟩
theorem rule_526bc4b7236d_13 (e : Evidence) :
    review check_526bc4b7236d_13 e = .fulfilled ∨ review check_526bc4b7236d_13 e = .exercised ∨
      review check_526bc4b7236d_13 e = .prohibited ↔ occurred check_526bc4b7236d_13 e :=
  event_iff check_526bc4b7236d_13 e
example : tests check_526bc4b7236d_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长沙市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f780b6d20
原文节选
第十四条（节选）　对建（构）筑物外立面的清洁管理，应当使用符合国家产品质量标准和环境保护要求的清洗剂、建筑涂料等产品，
正向行为及其限定核对
-/
def check_010ccf4d1ae8_14 : Rule :=
  ⟨"对建（构）筑物外立面的清洁管理，", .duty, none, "使用", "符合国家产品质量标准和环境保护要求的清洗剂、建筑涂料等产品"⟩
theorem rule_010ccf4d1ae8_14 (e : Evidence) :
    review check_010ccf4d1ae8_14 e = .fulfilled ∨ review check_010ccf4d1ae8_14 e = .exercised ∨
      review check_010ccf4d1ae8_14 e = .prohibited ↔ occurred check_010ccf4d1ae8_14 e :=
  event_iff check_010ccf4d1ae8_14 e
example : tests check_010ccf4d1ae8_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长沙市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f780b6d20
原文节选
第十九条（节选）　在城市道路上行驶的各类车辆应当保持车容整洁。
正向行为及其限定核对
-/
def check_010ccf4d1ae8_19 : Rule :=
  ⟨"在城市道路上行驶的各类车辆", .duty, none, "保持", "车容整洁"⟩
theorem rule_010ccf4d1ae8_19 (e : Evidence) :
    review check_010ccf4d1ae8_19 e = .fulfilled ∨ review check_010ccf4d1ae8_19 e = .exercised ∨
      review check_010ccf4d1ae8_19 e = .prohibited ↔ occurred check_010ccf4d1ae8_19 e :=
  event_iff check_010ccf4d1ae8_19 e
example : tests check_010ccf4d1ae8_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长沙市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24be88718da
原文节选
第七条（节选）　城市管理活动中应当维护公民、法人和其他组织的合法权益，
正向行为及其限定核对
-/
def check_936d43f730bf_7 : Rule :=
  ⟨"城市管理活动中", .duty, none, "维护", "公民、法人和其他组织的合法权益"⟩
theorem rule_936d43f730bf_7 (e : Evidence) :
    review check_936d43f730bf_7 e = .fulfilled ∨ review check_936d43f730bf_7 e = .exercised ∨
      review check_936d43f730bf_7 e = .prohibited ↔ occurred check_936d43f730bf_7 e :=
  event_iff check_936d43f730bf_7 e
example : tests check_936d43f730bf_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长沙市城市道路车辆通行若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb1eff917939
原文节选
第四条（节选）　摩托车、电动车、电动自行车、货运机动车驾驶人应当自觉遵守交通规则，
正向行为及其限定核对
-/
def check_35bf5e19674b_4 : Rule :=
  ⟨"摩托车、电动车、电动自行车、货运机动车驾驶人", .duty, (some "自觉"), "遵守", "交通规则"⟩
theorem rule_35bf5e19674b_4 (e : Evidence) :
    review check_35bf5e19674b_4 e = .fulfilled ∨ review check_35bf5e19674b_4 e = .exercised ∨
      review check_35bf5e19674b_4 e = .prohibited ↔ occurred check_35bf5e19674b_4 e :=
  event_iff check_35bf5e19674b_4 e
example : tests check_35bf5e19674b_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《长沙市大围山区域生态和人文资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a44da2074fd1
原文节选
第二十二条（节选）　浏阳市自然资源和规划、农业农村主管部门应当做好区域内七星岭湖洋梯田的保护和管理工作。
正向行为及其限定核对
-/
def check_23dc8af0ed94_22 : Rule :=
  ⟨"浏阳市自然资源和规划、农业农村主管部门", .duty, none, "做好", "区域内七星岭湖洋梯田的保护和管理工作"⟩
theorem rule_23dc8af0ed94_22 (e : Evidence) :
    review check_23dc8af0ed94_22 e = .fulfilled ∨ review check_23dc8af0ed94_22 e = .exercised ∨
      review check_23dc8af0ed94_22 e = .prohibited ↔ occurred check_23dc8af0ed94_22 e :=
  event_iff check_23dc8af0ed94_22 e
example : tests check_23dc8af0ed94_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长沙市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833edc8fa24644
原文节选
第三十八条（节选）　人民法院对适宜调解的案件可以引导当事人在登记立案前由特邀调解组织或者特邀调解员先行调解，
可选行为及其限定核对
-/
def check_0031ec4127a1_38 : Rule :=
  ⟨"人民法院对适宜调解的案件", .option, none, "引导", "当事人在登记立案前由特邀调解组织或者特邀调解员先行调解"⟩
theorem rule_0031ec4127a1_38 (e : Evidence) :
    review check_0031ec4127a1_38 e = .fulfilled ∨ review check_0031ec4127a1_38 e = .exercised ∨
      review check_0031ec4127a1_38 e = .prohibited ↔ occurred check_0031ec4127a1_38 e :=
  event_iff check_0031ec4127a1_38 e
example : tests check_0031ec4127a1_38 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《长沙市征地补偿安置若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199855afd01998f8c58031650
原文节选
第五条（节选）　征收农村村民住宅的安置补偿方式，应当尊重农村村民意愿，
正向行为及其限定核对
-/
def check_c5d8a3f74220_5 : Rule :=
  ⟨"征收农村村民住宅的安置补偿方式，", .duty, none, "尊重", "农村村民意愿"⟩
theorem rule_c5d8a3f74220_5 (e : Evidence) :
    review check_c5d8a3f74220_5 e = .fulfilled ∨ review check_c5d8a3f74220_5 e = .exercised ∨
      review check_c5d8a3f74220_5 e = .prohibited ↔ occurred check_c5d8a3f74220_5 e :=
  event_iff check_c5d8a3f74220_5 e
example : tests check_c5d8a3f74220_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长沙市株树桥水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282673c368fe
原文节选
第九条（节选）　自然保护区和一级保护区的水质应当分别达到国家《地表水环境质量标准》的Ⅰ类标准和Ⅱ类标准，
正向行为及其限定核对
-/
def check_d35091af297d_9 : Rule :=
  ⟨"自然保护区和一级保护区的水质", .duty, (some "分别"), "达到", "国家《地表水环境质量标准》的Ⅰ类标准和Ⅱ类标准"⟩
theorem rule_d35091af297d_9 (e : Evidence) :
    review check_d35091af297d_9 e = .fulfilled ∨ review check_d35091af297d_9 e = .exercised ∨
      review check_d35091af297d_9 e = .prohibited ↔ occurred check_d35091af297d_9 e :=
  event_iff check_d35091af297d_9 e
example : tests check_d35091af297d_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《长沙市湘江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447eb8a5f55
原文节选
第二十六条（节选）　新建的城镇和工业园区污水处理设施排放的出水水质应当达到《城镇污水处理厂污染物排放标准》一级A标准；
正向行为及其限定核对
-/
def check_4f541893adba_26 : Rule :=
  ⟨"新建的城镇和工业园区污水处理设施排放的出水水质", .duty, none, "达到", "《城镇污水处理厂污染物排放标准》一级A标准"⟩
theorem rule_4f541893adba_26 (e : Evidence) :
    review check_4f541893adba_26 e = .fulfilled ∨ review check_4f541893adba_26 e = .exercised ∨
      review check_4f541893adba_26 e = .prohibited ↔ occurred check_4f541893adba_26 e :=
  event_iff check_4f541893adba_26 e
example : tests check_4f541893adba_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长沙市灰汤地热资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a447ed554f9f
原文节选
第十三条（节选）　从事灰汤地热资源勘查的施工单位，必须具备相关法律、法规规定的资质条件。
正向行为及其限定核对
-/
def check_6e79316bbad8_13 : Rule :=
  ⟨"从事灰汤地热资源勘查的施工单位，", .duty, none, "具备", "相关法律、法规规定的资质条件"⟩
theorem rule_6e79316bbad8_13 (e : Evidence) :
    review check_6e79316bbad8_13 e = .fulfilled ∨ review check_6e79316bbad8_13 e = .exercised ∨
      review check_6e79316bbad8_13 e = .prohibited ↔ occurred check_6e79316bbad8_13 e :=
  event_iff check_6e79316bbad8_13 e
example : tests check_6e79316bbad8_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长沙市炭河里遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb11a1dd776b
原文节选
第三条（节选）　炭河里遗址保护应当贯彻国家文物工作方针，
正向行为及其限定核对
-/
def check_fe561022b93d_3 : Rule :=
  ⟨"炭河里遗址保护", .duty, none, "贯彻", "国家文物工作方针"⟩
theorem rule_fe561022b93d_3 (e : Evidence) :
    review check_fe561022b93d_3 e = .fulfilled ∨ review check_fe561022b93d_3 e = .exercised ∨
      review check_fe561022b93d_3 e = .prohibited ↔ occurred check_fe561022b93d_3 e :=
  event_iff check_fe561022b93d_3 e
example : tests check_fe561022b93d_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长沙市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4af7c1f1205
原文节选
第八条（节选）　纳入国土空间规划和燃气专项规划的燃气设施建设用地，未经法定程序调整规划，不得改变用途。
禁止行为与对象同案核对
-/
def check_a17f0c8551a5_8 : Rule :=
  ⟨"纳入国土空间规划和燃气专项规划的燃气设施建设用地，未经法定程序调整规划，", .ban, none, "改变", "用途"⟩
theorem rule_a17f0c8551a5_8 (e : Evidence) :
    review check_a17f0c8551a5_8 e = .fulfilled ∨ review check_a17f0c8551a5_8 e = .exercised ∨
      review check_a17f0c8551a5_8 e = .prohibited ↔ occurred check_a17f0c8551a5_8 e :=
  event_iff check_a17f0c8551a5_8 e
example : tests check_a17f0c8551a5_8 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《长沙市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4af7c1f1205
原文节选
第三十二条（节选）　燃气燃烧器具安装维修企业应当依法取得资质证书，
正向行为及其限定核对
-/
def check_a17f0c8551a5_32 : Rule :=
  ⟨"燃气燃烧器具安装维修企业", .duty, (some "依法"), "取得", "资质证书"⟩
theorem rule_a17f0c8551a5_32 (e : Evidence) :
    review check_a17f0c8551a5_32 e = .fulfilled ∨ review check_a17f0c8551a5_32 e = .exercised ∨
      review check_a17f0c8551a5_32 e = .prohibited ↔ occurred check_a17f0c8551a5_32 e :=
  event_iff check_a17f0c8551a5_32 e
example : tests check_a17f0c8551a5_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
原文节选
第十三条（节选）　任何单位、个人不得阻碍生活垃圾管理相关设施的建设，
禁止行为与对象同案核对
-/
def check_9a13eacbc090_13 : Rule :=
  ⟨"任何单位、个人", .ban, none, "阻碍", "生活垃圾管理相关设施的建设"⟩
theorem rule_9a13eacbc090_13 (e : Evidence) :
    review check_9a13eacbc090_13 e = .fulfilled ∨ review check_9a13eacbc090_13 e = .exercised ∨
      review check_9a13eacbc090_13 e = .prohibited ↔ occurred check_9a13eacbc090_13 e :=
  event_iff check_9a13eacbc090_13 e
example : tests check_9a13eacbc090_13 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《长沙铜官窑遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0e30d57684
原文节选
第三条（节选）　长沙铜官窑遗址保护应当贯彻国家文物工作方针，
正向行为及其限定核对
-/
def check_ccf8c61819f7_3 : Rule :=
  ⟨"长沙铜官窑遗址保护", .duty, none, "贯彻", "国家文物工作方针"⟩
theorem rule_ccf8c61819f7_3 (e : Evidence) :
    review check_ccf8c61819f7_3 e = .fulfilled ∨ review check_ccf8c61819f7_3 e = .exercised ∨
      review check_ccf8c61819f7_3 e = .prohibited ↔ occurred check_ccf8c61819f7_3 e :=
  event_iff check_ccf8c61819f7_3 e
example : tests check_ccf8c61819f7_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
