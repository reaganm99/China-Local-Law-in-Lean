import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第十条（节选）　需要调整或者停止适用有关地方性法规、地方政府规章的，由制定机关依法办理。
依法办理主体核对
-/
def check_d2f6b02d9abf_10 : Rule := ⟨"需要调整或者停止适用有关地方性法规、地方政府规章的，", "制定机关", .assigned, "办理"⟩
theorem rule_d2f6b02d9abf_10 (e : Evidence) :
    review check_d2f6b02d9abf_10 e = .confirmed ↔ verified check_d2f6b02d9abf_10 e :=
  verified_iff check_d2f6b02d9abf_10 e
example : tests check_d2f6b02d9abf_10 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《湖南省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819219859f0
原文节选
第三十五条（节选）　逾期未补建的，由城乡规划主管部门依法处理。
依法办理主体核对
-/
def check_b53a8b4113ec_35 : Rule := ⟨"逾期未补建的，", "城乡规划主管部门", .assigned, "处理"⟩
theorem rule_b53a8b4113ec_35 (e : Evidence) :
    review check_b53a8b4113ec_35 e = .confirmed ↔ verified check_b53a8b4113ec_35 e :=
  verified_iff check_b53a8b4113ec_35 e
example : tests check_b53a8b4113ec_35 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《湖南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f26411343ad9
原文节选
第三十六条（节选）　在农业机械生产、销售、维修、推广、技术培训等活动中，违反市场监督管理、产品质量监督管理、道路交通安全管理等方面法律、法规的，由有关部门依法处理。
依法办理主体核对
-/
def check_45a90e957fdf_36 : Rule := ⟨"在农业机械生产、销售、维修、推广、技术培训等活动中，违反市场监督管理、产品质量监督管理、道路交通安全管理等方面法律、法规的，", "有关部门", .assigned, "处理"⟩
theorem rule_45a90e957fdf_36 (e : Evidence) :
    review check_45a90e957fdf_36 e = .confirmed ↔ verified check_45a90e957fdf_36 e :=
  verified_iff check_45a90e957fdf_36 e
example : tests check_45a90e957fdf_36 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《湖南省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc00f75b40088
原文节选
第二十九条（节选）　拒不改正的，由有关部门依法进行处罚。
依法办理主体核对
-/
def check_3c4cde2b26c8_29 : Rule := ⟨"拒不改正的，", "有关部门", .assigned, "进行处罚"⟩
theorem rule_3c4cde2b26c8_29 (e : Evidence) :
    review check_3c4cde2b26c8_29 e = .confirmed ↔ verified check_3c4cde2b26c8_29 e :=
  verified_iff check_3c4cde2b26c8_29 e
example : tests check_3c4cde2b26c8_29 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《湖南省城镇划拨土地使用权管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768909ba9008b0
原文节选
第十二条（节选）　城镇建设涉及划拨土地使用权的，给予原土地使用者拆迁补偿和合理安置后，由县级以上人民政府依法收回该土地使用权。
依法办理主体核对
-/
def check_76d5e200440f_12 : Rule := ⟨"城镇建设涉及划拨土地使用权的，给予原土地使用者拆迁补偿和合理安置后，", "县级以上人民政府", .assigned, "收回该土地使用权"⟩
theorem rule_76d5e200440f_12 (e : Evidence) :
    review check_76d5e200440f_12 e = .confirmed ↔ verified check_76d5e200440f_12 e :=
  verified_iff check_76d5e200440f_12 e
example : tests check_76d5e200440f_12 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《湖南省城镇划拨土地使用权管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768909ba9008b0
原文节选
第二十条（节选）　造成土地使用者、受让方经济损失的，由批准单位依法承担赔偿责任。
依法办理主体核对
-/
def check_76d5e200440f_20 : Rule := ⟨"造成土地使用者、受让方经济损失的，", "批准单位", .assigned, "承担赔偿责任"⟩
theorem rule_76d5e200440f_20 (e : Evidence) :
    review check_76d5e200440f_20 e = .confirmed ↔ verified check_76d5e200440f_20 e :=
  verified_iff check_76d5e200440f_20 e
example : tests check_76d5e200440f_20 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《湖南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669f867927148
原文节选
第二十三条（节选）　对位于风景名胜区、自然保护区等区内的宗教活动场所，其所在地的县级以上人民政府应当依法协调、处理宗教活动场所与保护管理机构以及林业、园林、文物、旅游等部门的关系，维护宗教活动场所的合法权益。
依法履行事项核对
-/
def check_39a4b2aab65b_23 : Rule := ⟨"对位于风景名胜区、自然保护区等区内的宗教活动场所，", "其所在地的县级以上人民政府", .duty, "协调、处理宗教活动场所与保护管理机构以及林业、园林、文物、旅游等部门的关系，维护宗教活动场所的合法权益"⟩
theorem rule_39a4b2aab65b_23 (e : Evidence) :
    review check_39a4b2aab65b_23 e = .confirmed ↔ verified check_39a4b2aab65b_23 e :=
  verified_iff check_39a4b2aab65b_23 e
example : tests check_39a4b2aab65b_23 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19ff0513ec8
原文节选
第三十二条（节选）　给当事人造成损失的，由批准机关依法承担责任。
依法办理主体核对
-/
def check_34628f8b2e6d_32 : Rule := ⟨"给当事人造成损失的，", "批准机关", .assigned, "承担责任"⟩
theorem rule_34628f8b2e6d_32 (e : Evidence) :
    review check_34628f8b2e6d_32 e = .confirmed ↔ verified check_34628f8b2e6d_32 e :=
  verified_iff check_34628f8b2e6d_32 e
example : tests check_34628f8b2e6d_32 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e88522cc1
原文节选
第四十四条（节选）　违反本办法第二十三条规定，行政监督部门参与编制或者审查、确定标底的，标底无效，并由行政监察部门对有关行政监督部门的直接负责主管人员和其他直接责任人员依法给予行政处分。
依法办理主体核对
-/
def check_4067b4996b07_44 : Rule := ⟨"违反本办法第二十三条规定，行政监督部门参与编制或者审查、确定标底的，标底无效，并", "行政监察部门对有关行政监督部门的直接负责主管人员和其他直接责任人员", .assigned, "给予行政处分"⟩
theorem rule_4067b4996b07_44 (e : Evidence) :
    review check_4067b4996b07_44 e = .confirmed ↔ verified check_4067b4996b07_44 e :=
  verified_iff check_4067b4996b07_44 e
example : tests check_4067b4996b07_44 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08c03017bc2edaf4a00eb
原文节选
第三十五条（节选）　违反本办法第十六条第三款规定，改变养老机构建设用地用途或者容积率等土地使用条件的，由县级以上人民政府自然资源部门依法处理。
依法办理主体核对
-/
def check_7771e2965c12_35 : Rule := ⟨"违反本办法第十六条第三款规定，改变养老机构建设用地用途或者容积率等土地使用条件的，", "县级以上人民政府自然资源部门", .assigned, "处理"⟩
theorem rule_7771e2965c12_35 (e : Evidence) :
    review check_7771e2965c12_35 e = .confirmed ↔ verified check_7771e2965c12_35 e :=
  verified_iff check_7771e2965c12_35 e
example : tests check_7771e2965c12_35 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《湖南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbb4b260509e
原文节选
第二十八条（节选）　档案服务企业及其从业人员违反法律法规，谋取不正当利益、扰乱市场秩序的，由有关行政机关依法查处并按照国家和省有关规定将违法情况归集到社会信用信息共享平台，实施联合惩戒。
依法办理主体核对
-/
def check_8a4430e6e9e7_28 : Rule := ⟨"档案服务企业及其从业人员违反法律法规，谋取不正当利益、扰乱市场秩序的，", "有关行政机关", .assigned, "查处并按照国家和省有关规定将违法情况归集到社会信用信息共享平台，实施联合惩戒"⟩
theorem rule_8a4430e6e9e7_28 (e : Evidence) :
    review check_8a4430e6e9e7_28 e = .confirmed ↔ verified check_8a4430e6e9e7_28 e :=
  verified_iff check_8a4430e6e9e7_28 e
example : tests check_8a4430e6e9e7_28 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《湖南省武陵源世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176939a094e2582
原文节选
第四十四条（节选）　在张家界国家森林公园范围内，区人民政府有关行政管理部门可以依法委托张家界国家森林公园管理机构按照委托的权限实施行政处罚。
依法许可事项核对
-/
def check_74947b0dd3d5_44 : Rule := ⟨"在张家界国家森林公园范围内，", "区人民政府有关行政管理部门", .permission, "委托张家界国家森林公园管理机构按照委托的权限实施行政处罚"⟩
theorem rule_74947b0dd3d5_44 (e : Evidence) :
    review check_74947b0dd3d5_44 e = .confirmed ↔ verified check_74947b0dd3d5_44 e :=
  verified_iff check_74947b0dd3d5_44 e
example : tests check_74947b0dd3d5_44 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《湖南省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58684d940fc0
原文节选
第三十三条（节选）　货运车辆一年内违法超限运输超过三次的，由县级以上人民政府交通运输主管部门依法吊销该车辆的车辆营运证；
依法办理主体核对
-/
def check_58d2dc9e7847_33 : Rule := ⟨"货运车辆一年内违法超限运输超过三次的，", "县级以上人民政府交通运输主管部门", .assigned, "吊销该车辆的车辆营运证"⟩
theorem rule_58d2dc9e7847_33 (e : Evidence) :
    review check_58d2dc9e7847_33 e = .confirmed ↔ verified check_58d2dc9e7847_33 e :=
  verified_iff check_58d2dc9e7847_33 e
example : tests check_58d2dc9e7847_33 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《湖南省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbe1dc275e38
原文节选
第四十三条（节选）　各级人民政府、生态环境主管部门和其他负有环境保护监督管理职责的部门，在环境保护工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员由监察机关依法给予政务处分。
依法办理主体核对
-/
def check_42e9a6b7bb1e_43 : Rule := ⟨"各级人民政府、生态环境主管部门和其他负有环境保护监督管理职责的部门，在环境保护工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员", "监察机关", .assigned, "给予政务处分"⟩
theorem rule_42e9a6b7bb1e_43 (e : Evidence) :
    review check_42e9a6b7bb1e_43 e = .confirmed ↔ verified check_42e9a6b7bb1e_43 e :=
  verified_iff check_42e9a6b7bb1e_43 e
example : tests check_42e9a6b7bb1e_43 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《湖南省紫鹊界梯田梅山龙宫风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017693a34cf4187b
原文节选
第二十四条（节选）　造成行政相对人损失的，由审批机关依法予以赔偿；
依法办理主体核对
-/
def check_702541819ee8_24 : Rule := ⟨"造成行政相对人损失的，", "审批机关", .assigned, "予以赔偿"⟩
theorem rule_702541819ee8_24 (e : Evidence) :
    review check_702541819ee8_24 e = .confirmed ↔ verified check_702541819ee8_24 e :=
  verified_iff check_702541819ee8_24 e
example : tests check_702541819ee8_24 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《湖南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817192657b0
原文节选
第十五条（节选）　原选举单位应当依法补选。
依法履行事项核对
-/
def check_ea90f1dccf19_15 : Rule := ⟨"", "原选举单位", .duty, "补选"⟩
theorem rule_ea90f1dccf19_15 (e : Evidence) :
    review check_ea90f1dccf19_15 e = .confirmed ↔ verified check_ea90f1dccf19_15 e :=
  verified_iff check_ea90f1dccf19_15 e
example : tests check_ea90f1dccf19_15 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《湖南省财政监督条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbe3e58f5e61
原文节选
第二十条（节选）　拒不整改的，给予通报批评，对有关负责人和其他直接责任人员，由有关主管部门依法给予处理、处罚。
依法办理主体核对
-/
def check_08176057a61a_20 : Rule := ⟨"拒不整改的，给予通报批评，对有关负责人和其他直接责任人员，", "有关主管部门", .assigned, "给予处理、处罚"⟩
theorem rule_08176057a61a_20 (e : Evidence) :
    review check_08176057a61a_20 e = .confirmed ↔ verified check_08176057a61a_20 e :=
  verified_iff check_08176057a61a_20 e
example : tests check_08176057a61a_20 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《湖南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05732d8527ee9
原文节选
第二十一条（节选）　因建设项目和设施被拆除或者关闭，导致所有者或者经营者的合法权益受到损害的，有关人民政府应当依法予以补偿。
依法履行事项核对
-/
def check_f37370784f9c_21 : Rule := ⟨"因建设项目和设施被拆除或者关闭，导致所有者或者经营者的合法权益受到损害的，", "有关人民政府", .duty, "予以补偿"⟩
theorem rule_f37370784f9c_21 (e : Evidence) :
    review check_f37370784f9c_21 e = .confirmed ↔ verified check_f37370784f9c_21 e :=
  verified_iff check_f37370784f9c_21 e
example : tests check_f37370784f9c_21 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
