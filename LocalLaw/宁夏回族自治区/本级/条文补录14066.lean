import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《宁夏回族自治区绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d72595a732a
原文节选
第四十五条（节选）　工业建筑和国土空间规划确定的城镇建设用地范围以外的其他民用建筑，可以参照本条例规定进行建设和运营。
参照依据与可比性记录
-/
def check_91cf92da8b5d_45 : Rule :=
  ⟨"工业建筑和国土空间规划确定的城镇建设用地范围以外的其他民用建筑，可以", "本条例规定", "进行建设和运营", .reference⟩
theorem rule_91cf92da8b5d_45 (e : Evidence) :
    documented check_91cf92da8b5d_45 e = true ↔ e.sameVersion = true ∧ e.inScope check_91cf92da8b5d_45.matter = .yes ∧
      e.identified check_91cf92da8b5d_45.basis = .yes ∧ e.fits check_91cf92da8b5d_45.matter check_91cf92da8b5d_45.basis = .yes ∧
      condition check_91cf92da8b5d_45.mode e = true ∧ e.performed check_91cf92da8b5d_45.basis check_91cf92da8b5d_45.action = .yes :=
  documented_iff check_91cf92da8b5d_45 e
example : tests check_91cf92da8b5d_45 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《宁夏回族自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e891afac466d
原文节选
第八条（节选）　各级人民政府和有关部门对维护老年人合法权益和养老、孝老、敬老、助老成绩显著的组织、家庭或者个人，对参与社会发展做出突出贡献的老年人，按照国家有关规定给予表彰奖励。
转引依据与办理记录
-/
def check_3a8c87355fcf_8 : Rule :=
  ⟨"各级人民政府和有关部门对维护老年人合法权益和养老、孝老、敬老、助老成绩显著的组织、家庭或者个人，对参与社会发展做出突出贡献的老年人，", "国家有关规定", "给予表彰奖励", .direct⟩
theorem rule_3a8c87355fcf_8 (e : Evidence) :
    documented check_3a8c87355fcf_8 e = true ↔ e.sameVersion = true ∧ e.inScope check_3a8c87355fcf_8.matter = .yes ∧
      e.identified check_3a8c87355fcf_8.basis = .yes ∧ e.fits check_3a8c87355fcf_8.matter check_3a8c87355fcf_8.basis = .yes ∧
      condition check_3a8c87355fcf_8.mode e = true ∧ e.performed check_3a8c87355fcf_8.basis check_3a8c87355fcf_8.action = .yes :=
  documented_iff check_3a8c87355fcf_8 e
example : tests check_3a8c87355fcf_8 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196333e6a005cd1
原文节选
第十九条（节选）　年取用地表水或者地下水达到一定规模的规划和建设项目，应当按照国家和自治区有关规定开展节水评价。
转引依据与办理记录
-/
def check_fb7cbc8ec7c5_19 : Rule :=
  ⟨"年取用地表水或者地下水达到一定规模的规划和建设项目，应当", "国家和自治区有关规定", "开展节水评价", .direct⟩
theorem rule_fb7cbc8ec7c5_19 (e : Evidence) :
    documented check_fb7cbc8ec7c5_19 e = true ↔ e.sameVersion = true ∧ e.inScope check_fb7cbc8ec7c5_19.matter = .yes ∧
      e.identified check_fb7cbc8ec7c5_19.basis = .yes ∧ e.fits check_fb7cbc8ec7c5_19.matter check_fb7cbc8ec7c5_19.basis = .yes ∧
      condition check_fb7cbc8ec7c5_19.mode e = true ∧ e.performed check_fb7cbc8ec7c5_19.basis check_fb7cbc8ec7c5_19.action = .yes :=
  documented_iff check_fb7cbc8ec7c5_19 e
example : tests check_fb7cbc8ec7c5_19 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d4b83dc360c
原文节选
第五条（节选）　见义勇为基金会、协会在见义勇为工作机构的指导下，依照法律、法规和章程规定开展见义勇为人员慰问、帮扶等相关工作。
转引依据与办理记录
-/
def check_d13b2347e786_5 : Rule :=
  ⟨"见义勇为基金会、协会在见义勇为工作机构的指导下，", "法律、法规和章程规定", "开展见义勇为人员慰问、帮扶等相关工作", .direct⟩
theorem rule_d13b2347e786_5 (e : Evidence) :
    documented check_d13b2347e786_5 e = true ↔ e.sameVersion = true ∧ e.inScope check_d13b2347e786_5.matter = .yes ∧
      e.identified check_d13b2347e786_5.basis = .yes ∧ e.fits check_d13b2347e786_5.matter check_d13b2347e786_5.basis = .yes ∧
      condition check_d13b2347e786_5.mode e = true ∧ e.performed check_d13b2347e786_5.basis check_d13b2347e786_5.action = .yes :=
  documented_iff check_d13b2347e786_5 e
example : tests check_d13b2347e786_5 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d4b83dc360c
原文节选
第四十条（节选）　本自治区户籍居民在自治区行政区域外被确认为见义勇为人员的，参照本条例有关规定享受相关优待和保护。
参照依据与可比性记录
-/
def check_d13b2347e786_40 : Rule :=
  ⟨"本自治区户籍居民在自治区行政区域外被确认为见义勇为人员的，", "本条例有关规定", "享受相关优待和保护", .reference⟩
theorem rule_d13b2347e786_40 (e : Evidence) :
    documented check_d13b2347e786_40 e = true ↔ e.sameVersion = true ∧ e.inScope check_d13b2347e786_40.matter = .yes ∧
      e.identified check_d13b2347e786_40.basis = .yes ∧ e.fits check_d13b2347e786_40.matter check_d13b2347e786_40.basis = .yes ∧
      condition check_d13b2347e786_40.mode e = true ∧ e.performed check_d13b2347e786_40.basis check_d13b2347e786_40.action = .yes :=
  documented_iff check_d13b2347e786_40 e
example : tests check_d13b2347e786_40 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《宁夏回族自治区贺兰山东麓葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece
原文节选
第五十四条（节选）　自治区行政区域内，在贺兰山东麓葡萄酒地理标志产品保护产地范围以外从事酿酒葡萄种植、葡萄酒生产经营等活动的，参照本条例执行。
参照依据与可比性记录
-/
def check_c53e3c463fea_54 : Rule :=
  ⟨"自治区行政区域内，在贺兰山东麓葡萄酒地理标志产品保护产地范围以外从事酿酒葡萄种植、葡萄酒生产经营等活动的，", "本条例", "执行", .reference⟩
theorem rule_c53e3c463fea_54 (e : Evidence) :
    documented check_c53e3c463fea_54 e = true ↔ e.sameVersion = true ∧ e.inScope check_c53e3c463fea_54.matter = .yes ∧
      e.identified check_c53e3c463fea_54.basis = .yes ∧ e.fits check_c53e3c463fea_54.matter check_c53e3c463fea_54.basis = .yes ∧
      condition check_c53e3c463fea_54.mode e = true ∧ e.performed check_c53e3c463fea_54.basis check_c53e3c463fea_54.action = .yes :=
  documented_iff check_c53e3c463fea_54 e
example : tests check_c53e3c463fea_54 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《宁夏回族自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6f51870dd3
原文节选
第二十一条（节选）　在不适合人居和开展生产经营活动的沙化土地范围内，县级以上人民政府应当按照有关规定组织生态移民，进行治理或者封禁保护。
转引依据与办理记录
-/
def check_e821804081ee_21 : Rule :=
  ⟨"在不适合人居和开展生产经营活动的沙化土地范围内，县级以上人民政府应当", "有关规定", "组织生态移民，进行治理或者封禁保护", .direct⟩
theorem rule_e821804081ee_21 (e : Evidence) :
    documented check_e821804081ee_21 e = true ↔ e.sameVersion = true ∧ e.inScope check_e821804081ee_21.matter = .yes ∧
      e.identified check_e821804081ee_21.basis = .yes ∧ e.fits check_e821804081ee_21.matter check_e821804081ee_21.basis = .yes ∧
      condition check_e821804081ee_21.mode e = true ∧ e.performed check_e821804081ee_21.basis check_e821804081ee_21.action = .yes :=
  documented_iff check_e821804081ee_21 e
example : tests check_e821804081ee_21 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6f51870dd3
原文节选
第三十五条（节选）　因保护生态的特殊要求，沙化土地治理后经批准划为自然保护区、沙化土地封禁保护区或者生态公益林的，批准机关应当按照有关规定给予治理者经济补偿。
转引依据与办理记录
-/
def check_e821804081ee_35 : Rule :=
  ⟨"因保护生态的特殊要求，沙化土地治理后经批准划为自然保护区、沙化土地封禁保护区或者生态公益林的，批准机关应当", "有关规定", "给予治理者经济补偿", .direct⟩
theorem rule_e821804081ee_35 (e : Evidence) :
    documented check_e821804081ee_35 e = true ↔ e.sameVersion = true ∧ e.inScope check_e821804081ee_35.matter = .yes ∧
      e.identified check_e821804081ee_35.basis = .yes ∧ e.fits check_e821804081ee_35.matter check_e821804081ee_35.basis = .yes ∧
      condition check_e821804081ee_35.mode e = true ∧ e.performed check_e821804081ee_35.basis check_e821804081ee_35.action = .yes :=
  documented_iff check_e821804081ee_35 e
example : tests check_e821804081ee_35 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284442b003b3
原文节选
第十四条（节选）　自治区行政区域内的建设项目应当按照抗震设防要求和工程建设强制性标准进行勘查、设计、施工、监理和竣工验收。
转引依据与办理记录
-/
def check_32d46db29ecb_14 : Rule :=
  ⟨"自治区行政区域内的建设项目应当", "抗震设防要求和工程建设强制性标准", "进行勘查、设计、施工、监理和竣工验收", .direct⟩
theorem rule_32d46db29ecb_14 (e : Evidence) :
    documented check_32d46db29ecb_14 e = true ↔ e.sameVersion = true ∧ e.inScope check_32d46db29ecb_14.matter = .yes ∧
      e.identified check_32d46db29ecb_14.basis = .yes ∧ e.fits check_32d46db29ecb_14.matter check_32d46db29ecb_14.basis = .yes ∧
      condition check_32d46db29ecb_14.mode e = true ∧ e.performed check_32d46db29ecb_14.basis check_32d46db29ecb_14.action = .yes :=
  documented_iff check_32d46db29ecb_14 e
example : tests check_32d46db29ecb_14 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284442b003b3
原文节选
第二十二条（节选）　国家规定需要进行抗震性能鉴定的建设工程，住房城乡建设主管部门应当会同有关主管部门依照国家和自治区的有关规定制定抗震性能鉴定、核查登记规划和年度计划，报本级人民政府批准后实施。
转引依据与办理记录
-/
def check_32d46db29ecb_22 : Rule :=
  ⟨"国家规定需要进行抗震性能鉴定的建设工程，住房城乡建设主管部门应当会同有关主管部门", "国家和自治区的有关规定", "制定抗震性能鉴定、核查登记规划和年度计划，报本级人民政府批准后实施", .direct⟩
theorem rule_32d46db29ecb_22 (e : Evidence) :
    documented check_32d46db29ecb_22 e = true ↔ e.sameVersion = true ∧ e.inScope check_32d46db29ecb_22.matter = .yes ∧
      e.identified check_32d46db29ecb_22.basis = .yes ∧ e.fits check_32d46db29ecb_22.matter check_32d46db29ecb_22.basis = .yes ∧
      condition check_32d46db29ecb_22.mode e = true ∧ e.performed check_32d46db29ecb_22.basis check_32d46db29ecb_22.action = .yes :=
  documented_iff check_32d46db29ecb_22 e
example : tests check_32d46db29ecb_22 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016795aabe611cb2
原文节选
第三十三条（节选）　预算年度终了后，县级以上各级人民政府应当按照预算管理有关规定编制本级决算草案，提请本级人民代表大会常务委员会审查和批准。
转引依据与办理记录
-/
def check_8df3b1e7bbc7_33 : Rule :=
  ⟨"预算年度终了后，县级以上各级人民政府应当", "预算管理有关规定", "编制本级决算草案，提请本级人民代表大会常务委员会审查和批准", .direct⟩
theorem rule_8df3b1e7bbc7_33 (e : Evidence) :
    documented check_8df3b1e7bbc7_33 e = true ↔ e.sameVersion = true ∧ e.inScope check_8df3b1e7bbc7_33.matter = .yes ∧
      e.identified check_8df3b1e7bbc7_33.basis = .yes ∧ e.fits check_8df3b1e7bbc7_33.matter check_8df3b1e7bbc7_33.basis = .yes ∧
      condition check_8df3b1e7bbc7_33.mode e = true ∧ e.performed check_8df3b1e7bbc7_33.basis check_8df3b1e7bbc7_33.action = .yes :=
  documented_iff check_8df3b1e7bbc7_33 e
example : tests check_8df3b1e7bbc7_33 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区食品生产加工小作坊小经营店和食品小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5f0f910912
原文节选
第三十条（节选）　对查证属实的举报，县级以上人民政府食品安全监督管理等部门应当依照国家有关规定对举报人予以奖励。
转引依据与办理记录
-/
def check_a1ca83c44c25_30 : Rule :=
  ⟨"对查证属实的举报，县级以上人民政府食品安全监督管理等部门应当", "国家有关规定", "对举报人予以奖励", .direct⟩
theorem rule_a1ca83c44c25_30 (e : Evidence) :
    documented check_a1ca83c44c25_30 e = true ↔ e.sameVersion = true ∧ e.inScope check_a1ca83c44c25_30.matter = .yes ∧
      e.identified check_a1ca83c44c25_30.basis = .yes ∧ e.fits check_a1ca83c44c25_30.matter check_a1ca83c44c25_30.basis = .yes ∧
      condition check_a1ca83c44c25_30.mode e = true ∧ e.performed check_a1ca83c44c25_30.basis check_a1ca83c44c25_30.action = .yes :=
  documented_iff check_a1ca83c44c25_30 e
example : tests check_a1ca83c44c25_30 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
