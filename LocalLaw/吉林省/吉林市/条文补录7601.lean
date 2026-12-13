import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《吉林市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a04603d7b5bd9
原文节选
第十条（节选）　建设单位应当积极配合筹备组工作，
正向行为及其限定核对
-/
def check_8b1d0031dabf_10 : Rule :=
  ⟨"建设单位", .duty, (some "积极"), "配合", "筹备组工作"⟩
theorem rule_8b1d0031dabf_10 (e : Evidence) :
    review check_8b1d0031dabf_10 e = .fulfilled ∨ review check_8b1d0031dabf_10 e = .exercised ∨
      review check_8b1d0031dabf_10 e = .prohibited ↔ occurred check_8b1d0031dabf_10 e :=
  event_iff check_8b1d0031dabf_10 e
example : tests check_8b1d0031dabf_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第二十九条（节选）　住宅房屋的被征收人选择在改建地段进行房屋产权调换的，负责房屋征收工作的人民政府应当提供改建地段或者就近地段的产权调换房屋。
正向行为及其限定核对
-/
def check_8504fb5c92d5_29 : Rule :=
  ⟨"住宅房屋的被征收人选择在改建地段进行房屋产权调换的，负责房屋征收工作的人民政府", .duty, none, "提供", "改建地段或者就近地段的产权调换房屋"⟩
theorem rule_8504fb5c92d5_29 (e : Evidence) :
    review check_8504fb5c92d5_29 e = .fulfilled ∨ review check_8504fb5c92d5_29 e = .exercised ∨
      review check_8504fb5c92d5_29 e = .prohibited ↔ occurred check_8504fb5c92d5_29 e :=
  event_iff check_8504fb5c92d5_29 e
example : tests check_8504fb5c92d5_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666def3f501b6
原文节选
第六条（节选）　任何单位和个人都不得擅自改变绿线内用地性质或者破坏绿线内用地的地形、地貌、水体和植被，
禁止行为明示修饰语核对
-/
def check_64316005f936_6 : Rule :=
  ⟨"任何单位和个人都", .ban, (some "擅自"), "改变", "绿线内用地性质或者破坏绿线内用地的地形、地貌、水体和植被"⟩
theorem rule_64316005f936_6 (e : Evidence) :
    review check_64316005f936_6 e = .fulfilled ∨ review check_64316005f936_6 e = .exercised ∨
      review check_64316005f936_6 e = .prohibited ↔ occurred check_64316005f936_6 e :=
  event_iff check_64316005f936_6 e
example : tests check_64316005f936_6 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .notTriggered, .pending, .notTriggered, .notTriggered] := by rfl

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文节选
第三十二条（节选）　财政主管部门应当保障桥涵安全检测和维修的专项资金。
正向行为及其限定核对
-/
def check_0ecadfda04d0_32 : Rule :=
  ⟨"财政主管部门", .duty, none, "保障", "桥涵安全检测和维修的专项资金"⟩
theorem rule_0ecadfda04d0_32 (e : Evidence) :
    review check_0ecadfda04d0_32 e = .fulfilled ∨ review check_0ecadfda04d0_32 e = .exercised ∨
      review check_0ecadfda04d0_32 e = .prohibited ↔ occurred check_0ecadfda04d0_32 e :=
  event_iff check_0ecadfda04d0_32 e
example : tests check_0ecadfda04d0_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文节选
第四十八条（节选）　汛期或者进行排水设施抢修等特殊情况，排水户应当服从市政设施管理机构的统一调度，
正向行为及其限定核对
-/
def check_0ecadfda04d0_48 : Rule :=
  ⟨"汛期或者进行排水设施抢修等特殊情况，排水户", .duty, none, "服从", "市政设施管理机构的统一调度"⟩
theorem rule_0ecadfda04d0_48 (e : Evidence) :
    review check_0ecadfda04d0_48 e = .fulfilled ∨ review check_0ecadfda04d0_48 e = .exercised ∨
      review check_0ecadfda04d0_48 e = .prohibited ↔ occurred check_0ecadfda04d0_48 e :=
  event_iff check_0ecadfda04d0_48 e
example : tests check_0ecadfda04d0_48 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林市文明祭祀管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018616603f426460
原文节选
第十三条（节选）　本行政区域的各县（市）文明祭祀管理活动可以参照执行本条例。
可选行为及其限定核对
-/
def check_2c90b9e5672d_13 : Rule :=
  ⟨"本行政区域的各县（市）文明祭祀管理活动", .option, none, "参照", "执行本条例"⟩
theorem rule_2c90b9e5672d_13 (e : Evidence) :
    review check_2c90b9e5672d_13 e = .fulfilled ∨ review check_2c90b9e5672d_13 e = .exercised ∨
      review check_2c90b9e5672d_13 e = .prohibited ↔ occurred check_2c90b9e5672d_13 e :=
  event_iff check_2c90b9e5672d_13 e
example : tests check_2c90b9e5672d_13 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《吉林市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666df9ccb01c2
原文节选
第二十七条（节选）　向综合档案馆和专业档案馆移交、捐赠、寄存档案的单位和个人，对其档案享有优先利用及对其档案中不宜向社会开放的部分提出限制利用的权利，档案馆应当维护其合法权益。
正向行为及其限定核对
-/
def check_b19f1ba95a1e_27 : Rule :=
  ⟨"向综合档案馆和专业档案馆移交、捐赠、寄存档案的单位和个人，对其档案享有优先利用及对其档案中不宜向社会开放的部分提出限制利用的权利，档案馆", .duty, none, "维护", "其合法权益"⟩
theorem rule_b19f1ba95a1e_27 (e : Evidence) :
    review check_b19f1ba95a1e_27 e = .fulfilled ∨ review check_b19f1ba95a1e_27 e = .exercised ∨
      review check_b19f1ba95a1e_27 e = .prohibited ↔ occurred check_b19f1ba95a1e_27 e :=
  event_iff check_b19f1ba95a1e_27 e
example : tests check_b19f1ba95a1e_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666dc25674eae
原文节选
第十五条（节选）　建立殡仪馆及其附属设施的费用，应当列入地方财政预算。
正向行为及其限定核对
-/
def check_2db5647f2741_15 : Rule :=
  ⟨"建立殡仪馆及其附属设施的费用，", .duty, none, "列入", "地方财政预算"⟩
theorem rule_2db5647f2741_15 (e : Evidence) :
    review check_2db5647f2741_15 e = .fulfilled ∨ review check_2db5647f2741_15 e = .exercised ∨
      review check_2db5647f2741_15 e = .prohibited ↔ occurred check_2db5647f2741_15 e :=
  event_iff check_2db5647f2741_15 e
example : tests check_2db5647f2741_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199c82953533f6b
原文节选
第十七条（节选）　气候可行性论证，应当使用气象主管机构所属的气象台（站）直接提供或者经当地气象主管机构审查的气象资料。
正向行为及其限定核对
-/
def check_bc61d3ffe012_17 : Rule :=
  ⟨"气候可行性论证，", .duty, none, "使用", "气象主管机构所属的气象台（站）直接提供或者经当地气象主管机构审查的气象资料"⟩
theorem rule_bc61d3ffe012_17 (e : Evidence) :
    review check_bc61d3ffe012_17 e = .fulfilled ∨ review check_bc61d3ffe012_17 e = .exercised ∨
      review check_bc61d3ffe012_17 e = .prohibited ↔ occurred check_bc61d3ffe012_17 e :=
  event_iff check_bc61d3ffe012_17 e
example : tests check_bc61d3ffe012_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199c82953533f6b
原文节选
第三十三条（节选）　从事防雷装置安装设计、施工、检测的单位和个人，必须取得相应的资质和资格。
正向行为及其限定核对
-/
def check_bc61d3ffe012_33 : Rule :=
  ⟨"从事防雷装置安装设计、施工、检测的单位和个人，", .duty, none, "取得", "相应的资质和资格"⟩
theorem rule_bc61d3ffe012_33 (e : Evidence) :
    review check_bc61d3ffe012_33 e = .fulfilled ∨ review check_bc61d3ffe012_33 e = .exercised ∨
      review check_bc61d3ffe012_33 e = .prohibited ↔ occurred check_bc61d3ffe012_33 e :=
  event_iff check_bc61d3ffe012_33 e
example : tests check_bc61d3ffe012_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017640ca4ecb64a2
原文节选
第九条（节选）　河道整治与建设、河道资源的开发利用，应当服从河道整治规划，
正向行为及其限定核对
-/
def check_1730cf77969b_9 : Rule :=
  ⟨"河道整治与建设、河道资源的开发利用，", .duty, none, "服从", "河道整治规划"⟩
theorem rule_1730cf77969b_9 (e : Evidence) :
    review check_1730cf77969b_9 e = .fulfilled ∨ review check_1730cf77969b_9 e = .exercised ∨
      review check_1730cf77969b_9 e = .prohibited ↔ occurred check_1730cf77969b_9 e :=
  event_iff check_1730cf77969b_9 e
example : tests check_1730cf77969b_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《吉林市科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e713971d3
原文节选
第十四条（节选）　科协及所属科学技术团体可以接受国家机关或者有关部门的委托，
可选行为及其限定核对
-/
def check_5f03ad9ae78d_14 : Rule :=
  ⟨"科协及所属科学技术团体", .option, none, "接受", "国家机关或者有关部门的委托"⟩
theorem rule_5f03ad9ae78d_14 (e : Evidence) :
    review check_5f03ad9ae78d_14 e = .fulfilled ∨ review check_5f03ad9ae78d_14 e = .exercised ∨
      review check_5f03ad9ae78d_14 e = .prohibited ↔ occurred check_5f03ad9ae78d_14 e :=
  event_iff check_5f03ad9ae78d_14 e
example : tests check_5f03ad9ae78d_14 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《吉林市高危体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf93fbe02134
原文节选
第十一条（节选）　高危体育经营活动中从事教练、裁判、救护等专业技术人员，必须取得相应的资格证书。
正向行为及其限定核对
-/
def check_d67817f844a9_11 : Rule :=
  ⟨"高危体育经营活动中从事教练、裁判、救护等专业技术人员，", .duty, none, "取得", "相应的资格证书"⟩
theorem rule_d67817f844a9_11 (e : Evidence) :
    review check_d67817f844a9_11 e = .fulfilled ∨ review check_d67817f844a9_11 e = .exercised ∨
      review check_d67817f844a9_11 e = .prohibited ↔ occurred check_d67817f844a9_11 e :=
  event_iff check_d67817f844a9_11 e
example : tests check_d67817f844a9_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
