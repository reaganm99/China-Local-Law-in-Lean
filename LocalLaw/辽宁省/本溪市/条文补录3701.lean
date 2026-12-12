import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《本溪市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee16512dde
原文节选
第三十五条（节选）　因公共利益需要征收中小企业合法使用的土地或者搬迁其经营场所、生产生活设施，导致企业正常生产经营活动受到影响的，政府以及有关部门应当妥善安置，并依法给予补偿。
条件履责分支核对
-/
def check_3f46e00aabba_35 : Rule := ⟨"因公共利益需要征收中小企业合法使用的土地或者搬迁其经营场所、生产生活设施，导致企业正常生产经营活动受到影响的", .caseFact, "政府以及有关部门", .duty, "妥善安置，并依法给予补偿"⟩
theorem rule_3f46e00aabba_35 (e : Evidence) :
    favorable (review check_3f46e00aabba_35 e) ↔ supported check_3f46e00aabba_35 e :=
  review_iff check_3f46e00aabba_35 e
example : tests check_3f46e00aabba_35 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《本溪市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdb0883ebc
原文节选
第三十八条（节选）　需要调整城市供水价格的，有关部门应当组织听证，按照规定适时调整。
条件履责分支核对
-/
def check_2e50890532d3_38 : Rule := ⟨"需要调整城市供水价格的", .caseFact, "有关部门", .duty, "组织听证，按照规定适时调整"⟩
theorem rule_2e50890532d3_38 (e : Evidence) :
    favorable (review check_2e50890532d3_38 e) ↔ supported check_2e50890532d3_38 e :=
  review_iff check_2e50890532d3_38 e
example : tests check_2e50890532d3_38 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《本溪市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168833dbcd1197b
原文节选
第二十条（节选）　热用户、征收部门要求退出集中供热网络的，应当在不影响其他热用户供热和保证供热系统运行安全情况下，在距供热期开始六十日前与供热单位签订退网协议。
条件履责分支核对
-/
def check_d01c37a854c2_20 : Rule := ⟨"热用户、征收部门要求退出集中供热网络的", .caseFact, "", .duty, "在不影响其他热用户供热和保证供热系统运行安全情况下，在距供热期开始六十日前与供热单位签订退网协议"⟩
theorem rule_d01c37a854c2_20 (e : Evidence) :
    favorable (review check_d01c37a854c2_20 e) ↔ supported check_d01c37a854c2_20 e :=
  review_iff check_d01c37a854c2_20 e
example : tests check_d01c37a854c2_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《本溪市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1518f494491
原文节选
第十一条（节选）　新建、改建或者扩建交通枢纽、商业中心、住宅小区、产业集中区、旅游景点、学校、医院等人员密集场所，需要配套建设公共交通设施的，市规划主管部门应当在规划条件中明确；
条件履责分支核对
-/
def check_85417078c8b3_11 : Rule := ⟨"新建、改建或者扩建交通枢纽、商业中心、住宅小区、产业集中区、旅游景点、学校、医院等人员密集场所，需要配套建设公共交通设施的", .caseFact, "市规划主管部门", .duty, "在规划条件中明确"⟩
theorem rule_85417078c8b3_11 (e : Evidence) :
    favorable (review check_85417078c8b3_11 e) ↔ supported check_85417078c8b3_11 e :=
  review_iff check_85417078c8b3_11 e
example : tests check_85417078c8b3_11 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《本溪市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1518f494491
原文节选
第十三条（节选）　分期开发、分期交付使用的建设项目，在公共交通设施建成前，应当根据需要设置过渡设施。
事前履责分支核对
-/
def check_85417078c8b3_13 : Rule := ⟨"分期开发、分期交付使用的建设项目，在公共交通设施建成前", .before, "", .duty, "根据需要设置过渡设施"⟩
theorem rule_85417078c8b3_13 (e : Evidence) :
    favorable (review check_85417078c8b3_13 e) ↔ supported check_85417078c8b3_13 e :=
  review_iff check_85417078c8b3_13 e
example : tests check_85417078c8b3_13 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《本溪市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886fce57eb1946
原文节选
第二十四条（节选）　因施工或者其他作业可能影响城市生活垃圾清运的，施工单位或者作业单位应当事先告知市容和环境卫生行政主管部门，并采取相应措施，保证城市生活垃圾正常清运。
条件履责分支核对
-/
def check_706c2240a204_24 : Rule := ⟨"因施工或者其他作业可能影响城市生活垃圾清运的", .caseFact, "施工单位或者作业单位", .duty, "事先告知市容和环境卫生行政主管部门，并采取相应措施，保证城市生活垃圾正常清运"⟩
theorem rule_706c2240a204_24 (e : Evidence) :
    favorable (review check_706c2240a204_24 e) ↔ supported check_706c2240a204_24 e :=
  review_iff check_706c2240a204_24 e
example : tests check_706c2240a204_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《本溪市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b56ea1aac
原文节选
第二十五条（节选）　房产中介服务机构和专业人员实行年检制度，未按国家规定取得执业资格的房产中介专业人员和房产中介服务机构年检不合格的，不得从事房产中介业务。
条件禁令分支核对
-/
def check_20d1ccc376ad_25 : Rule := ⟨"房产中介服务机构和专业人员实行年检制度，未按国家规定取得执业资格的房产中介专业人员和房产中介服务机构年检不合格的", .caseFact, "", .ban, "从事房产中介业务"⟩
theorem rule_20d1ccc376ad_25 (e : Evidence) :
    favorable (review check_20d1ccc376ad_25 e) ↔ supported check_20d1ccc376ad_25 e :=
  review_iff check_20d1ccc376ad_25 e
example : tests check_20d1ccc376ad_25 =
    [.forbiddenAct, .pending, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《本溪市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f7a07e772240e
原文节选
第十七条（节选）　失业人员在享受失业保险金期间，实现自谋职业、自主创业或者从事个体经营的，可以向失业保险经办机构申请一次性领取剩余期限的失业保险金。
条件授权分支核对
-/
def check_95bc22e31300_17 : Rule := ⟨"失业人员在享受失业保险金期间，实现自谋职业、自主创业或者从事个体经营的", .caseFact, "", .permission, "向失业保险经办机构申请一次性领取剩余期限的失业保险金"⟩
theorem rule_95bc22e31300_17 (e : Evidence) :
    favorable (review check_95bc22e31300_17 e) ↔ supported check_95bc22e31300_17 e :=
  review_iff check_95bc22e31300_17 e
example : tests check_95bc22e31300_17 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
原文节选
第十二条（节选）　县（区）人民政府未完成跨界断面水质考核指标的，责任地区人民政府应当交纳生态补偿金，补偿金由市财政部门通过财政直接代扣。
条件履责分支核对
-/
def check_cc71a3922a2c_12 : Rule := ⟨"县（区）人民政府未完成跨界断面水质考核指标的", .caseFact, "责任地区人民政府", .duty, "交纳生态补偿金，补偿金由市财政部门通过财政直接代扣"⟩
theorem rule_cc71a3922a2c_12 (e : Evidence) :
    favorable (review check_cc71a3922a2c_12 e) ↔ supported check_cc71a3922a2c_12 e :=
  review_iff check_cc71a3922a2c_12 e
example : tests check_cc71a3922a2c_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
原文节选
第十三条（节选）　工业园区、风景旅游区、城市新区等区域性开发建设项目，在编制区域建设规划时，应当配套建设污水处理设施，保证水质达到流域水环境功能区划要求。
当时履责分支核对
-/
def check_cc71a3922a2c_13 : Rule := ⟨"工业园区、风景旅游区、城市新区等区域性开发建设项目，在编制区域建设规划时", .atEvent, "", .duty, "配套建设污水处理设施，保证水质达到流域水环境功能区划要求"⟩
theorem rule_cc71a3922a2c_13 (e : Evidence) :
    favorable (review check_cc71a3922a2c_13 e) ↔ supported check_cc71a3922a2c_13 e :=
  review_iff check_cc71a3922a2c_13 e
example : tests check_cc71a3922a2c_13 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文节选
第三十一条（节选）　其他管理人受物业服务企业委托，在物业管理区域内从事物业管理活动的，应当与物业服务企业签订委托协议，明确双方的权利与义务。
条件履责分支核对
-/
def check_aebbb4524b01_31 : Rule := ⟨"其他管理人受物业服务企业委托，在物业管理区域内从事物业管理活动的", .caseFact, "", .duty, "与物业服务企业签订委托协议，明确双方的权利与义务"⟩
theorem rule_aebbb4524b01_31 (e : Evidence) :
    favorable (review check_aebbb4524b01_31 e) ↔ supported check_aebbb4524b01_31 e :=
  review_iff check_aebbb4524b01_31 e
example : tests check_aebbb4524b01_31 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文节选
第五十一条（节选）　物业服务企业或其他管理人，未能采取措施及时抢修损坏的物业共用部位、设施设备，造成业主、物业使用人财产损失的，应当承担赔偿责任。
条件履责分支核对
-/
def check_aebbb4524b01_51 : Rule := ⟨"物业服务企业或其他管理人，未能采取措施及时抢修损坏的物业共用部位、设施设备，造成业主、物业使用人财产损失的", .caseFact, "", .duty, "承担赔偿责任"⟩
theorem rule_aebbb4524b01_51 (e : Evidence) :
    favorable (review check_aebbb4524b01_51 e) ↔ supported check_aebbb4524b01_51 e :=
  review_iff check_aebbb4524b01_51 e
example : tests check_aebbb4524b01_51 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《本溪市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130181145476af196a
原文节选
第十九条（节选）　交付的垃圾不符合分类规定的，应当要求其重新归集，再按规定交付；
条件履责分支核对
-/
def check_b347e2929cd9_19 : Rule := ⟨"交付的垃圾不符合分类规定的", .caseFact, "", .duty, "要求其重新归集，再按规定交付"⟩
theorem rule_b347e2929cd9_19 (e : Evidence) :
    favorable (review check_b347e2929cd9_19 e) ↔ supported check_b347e2929cd9_19 e :=
  review_iff check_b347e2929cd9_19 e
example : tests check_b347e2929cd9_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《本溪市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301759756dc0e67a8
原文节选
第十七条（节选）　在可能影响电力设施安全的区域内进行从事采矿或者探矿的，在申请办理探矿许可证或采矿许可证前，应当事先征求电力管理部门及电力设施产权单位意见。
事前履责分支核对
-/
def check_fd4160b97f50_17 : Rule := ⟨"在可能影响电力设施安全的区域内进行从事采矿或者探矿的，在申请办理探矿许可证或采矿许可证前", .before, "", .duty, "事先征求电力管理部门及电力设施产权单位意见"⟩
theorem rule_fd4160b97f50_17 (e : Evidence) :
    favorable (review check_fd4160b97f50_17 e) ↔ supported check_fd4160b97f50_17 e :=
  review_iff check_fd4160b97f50_17 e
example : tests check_fd4160b97f50_17 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《本溪市红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f72f1726118
原文节选
第十六条（节选）　非国有红色旧址、遗址有损毁危险，保护责任人不具备修缮能力的，县（区）人民政府应当给予帮助，或者通过依法交换、购买等方式保护。
条件履责分支核对
-/
def check_1358dffe842e_16 : Rule := ⟨"非国有红色旧址、遗址有损毁危险，保护责任人不具备修缮能力的", .caseFact, "县（区）人民政府", .duty, "给予帮助，或者通过依法交换、购买等方式保护"⟩
theorem rule_1358dffe842e_16 (e : Evidence) :
    favorable (review check_1358dffe842e_16 e) ↔ supported check_1358dffe842e_16 e :=
  review_iff check_1358dffe842e_16 e
example : tests check_1358dffe842e_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《本溪市绿色矿山建设条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c52effba07fa
原文节选
第十九条（节选）　采矿权人在矿山生产过程中或者在停办和关闭矿山前，应当根据矿山地质环境保护与土地复垦方案，按照谁破坏谁治理、边开采边治理的原则，履行矿山地质环境保护与土地复垦义务。
事前履责分支核对
-/
def check_04824f619835_19 : Rule := ⟨"采矿权人在矿山生产过程中或者在停办和关闭矿山前", .before, "", .duty, "根据矿山地质环境保护与土地复垦方案，按照谁破坏谁治理、边开采边治理的原则，履行矿山地质环境保护与土地复垦义务"⟩
theorem rule_04824f619835_19 (e : Evidence) :
    favorable (review check_04824f619835_19 e) ↔ supported check_04824f619835_19 e :=
  review_iff check_04824f619835_19 e
example : tests check_04824f619835_19 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《本溪市野生鱼类保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8fb3d9d24d9
原文节选
第九条（节选）　在野生鱼类洄游通道建闸、筑坝，对野生鱼类生存环境有严重影响的，建设单位应当建造过鱼设施或者采取其他补救措施。
条件履责分支核对
-/
def check_cb6c914ff5f0_9 : Rule := ⟨"在野生鱼类洄游通道建闸、筑坝，对野生鱼类生存环境有严重影响的", .caseFact, "建设单位", .duty, "建造过鱼设施或者采取其他补救措施"⟩
theorem rule_cb6c914ff5f0_9 (e : Evidence) :
    favorable (review check_cb6c914ff5f0_9 e) ↔ supported check_cb6c914ff5f0_9 e :=
  review_iff check_cb6c914ff5f0_9 e
example : tests check_cb6c914ff5f0_9 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
