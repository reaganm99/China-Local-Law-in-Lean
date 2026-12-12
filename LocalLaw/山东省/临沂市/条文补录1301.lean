import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文节选
第五十二条（节选）　实施行政处罚不得擅自突破裁量基准。
擅自行为限制
-/
def check_4042fff46363_52 : Rule := ⟨.unilateral, "实施行政处罚", "擅自", "突破裁量基准"⟩
theorem rule_4042fff46363_52 (e : Evidence) :
    review check_4042fff46363_52 e = .conflict ↔ conflictFacts check_4042fff46363_52 e :=
  conflict_iff check_4042fff46363_52 e
example : tests check_4042fff46363_52 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《临沂市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187977a62601d59
原文节选
第十六条（节选）　供热企业不得延迟或者提前结束供热。
直接禁止行为
-/
def check_48a761f06ac4_16 : Rule := ⟨.direct, "供热企业", "", "延迟或者提前结束供热"⟩
theorem rule_48a761f06ac4_16 (e : Evidence) :
    review check_48a761f06ac4_16 e = .conflict ↔ conflictFacts check_48a761f06ac4_16 e :=
  conflict_iff check_48a761f06ac4_16 e
example : tests check_48a761f06ac4_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文节选
第四十三条（节选）　禁止利用养老机构的场地、建筑物、设施开展与养老服务无关的活动。
直接禁止行为
-/
def check_dfa819ccc36d_43 : Rule := ⟨.direct, "", "", "利用养老机构的场地、建筑物、设施开展与养老服务无关的活动"⟩
theorem rule_dfa819ccc36d_43 (e : Evidence) :
    review check_dfa819ccc36d_43 e = .conflict ↔ conflictFacts check_dfa819ccc36d_43 e :=
  conflict_iff check_dfa819ccc36d_43 e
example : tests check_dfa819ccc36d_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《临沂市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd
原文节选
第八条（节选）　任何组织、单位或者个人不得擅自改变城乡规划。
擅自行为限制
-/
def check_d85671a16a8c_8 : Rule := ⟨.unilateral, "任何组织、单位或者个人", "擅自", "改变城乡规划"⟩
theorem rule_d85671a16a8c_8 (e : Evidence) :
    review check_d85671a16a8c_8 e = .conflict ↔ conflictFacts check_d85671a16a8c_8 e :=
  conflict_iff check_d85671a16a8c_8 e
example : tests check_d85671a16a8c_8 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《临沂市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec8c488906f5
原文节选
第二十八条（节选）　禁止在城镇建（构）筑物、公共设施、路面、立杆、树木等处非法张贴、悬挂、涂写、刻画。
直接禁止行为
-/
def check_0321c164980a_28 : Rule := ⟨.direct, "", "", "在城镇建（构）筑物、公共设施、路面、立杆、树木等处非法张贴、悬挂、涂写、刻画"⟩
theorem rule_0321c164980a_28 (e : Evidence) :
    review check_0321c164980a_28 e = .conflict ↔ conflictFacts check_0321c164980a_28 e :=
  conflict_iff check_0321c164980a_28 e
example : tests check_0321c164980a_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《临沂市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0241bbf5d7f79
原文节选
第三十七条（节选）　禁止在人口集中地区和其他依法需要特殊保护的区域焚烧沥青、油毡、橡胶、塑料、皮革、垃圾及其他产生有毒有害烟尘和恶臭气体的物质。
直接禁止行为
-/
def check_e9af02c37e22_37 : Rule := ⟨.direct, "", "", "在人口集中地区和其他依法需要特殊保护的区域焚烧沥青、油毡、橡胶、塑料、皮革、垃圾及其他产生有毒有害烟尘和恶臭气体的物质"⟩
theorem rule_e9af02c37e22_37 (e : Evidence) :
    review check_e9af02c37e22_37 e = .conflict ↔ conflictFacts check_e9af02c37e22_37 e :=
  conflict_iff check_e9af02c37e22_37 e
example : tests check_e9af02c37e22_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《临沂市文明乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c44e208314cb
原文节选
第十一条（节选）　禁止借婚姻索取财物。
直接禁止行为
-/
def check_5697bfb4a235_11 : Rule := ⟨.direct, "", "", "借婚姻索取财物"⟩
theorem rule_5697bfb4a235_11 (e : Evidence) :
    review check_5697bfb4a235_11 e = .conflict ↔ conflictFacts check_5697bfb4a235_11 e :=
  conflict_iff check_5697bfb4a235_11 e
example : tests check_5697bfb4a235_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《临沂市文明乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c44e208314cb
原文节选
第十七条（节选）　在农村地区开展殡葬活动不得妨碍社会公共秩序、危害公共安全、侵害他人合法权益和污染环境。
直接禁止行为
-/
def check_5697bfb4a235_17 : Rule := ⟨.direct, "在农村地区开展殡葬活动", "", "妨碍社会公共秩序、危害公共安全、侵害他人合法权益和污染环境"⟩
theorem rule_5697bfb4a235_17 (e : Evidence) :
    review check_5697bfb4a235_17 e = .conflict ↔ conflictFacts check_5697bfb4a235_17 e :=
  conflict_iff check_5697bfb4a235_17 e
example : tests check_5697bfb4a235_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《临沂市文明乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c44e208314cb
原文节选
第十八条（节选）　禁止违规土葬、乱埋乱葬、超标准建墓立碑等行为。
直接禁止行为
-/
def check_5697bfb4a235_18 : Rule := ⟨.direct, "", "", "违规土葬、乱埋乱葬、超标准建墓立碑等行为"⟩
theorem rule_5697bfb4a235_18 (e : Evidence) :
    review check_5697bfb4a235_18 e = .conflict ↔ conflictFacts check_5697bfb4a235_18 e :=
  conflict_iff check_5697bfb4a235_18 e
example : tests check_5697bfb4a235_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《临沂市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58898987ed9
原文节选
第二十二条（节选）　电梯生产、维护保养单位不得采用任何技术手段影响电梯正常运行。
直接禁止行为
-/
def check_43edd8188fe4_22 : Rule := ⟨.direct, "电梯生产、维护保养单位", "", "采用任何技术手段影响电梯正常运行"⟩
theorem rule_43edd8188fe4_22 (e : Evidence) :
    review check_43edd8188fe4_22 e = .conflict ↔ conflictFacts check_43edd8188fe4_22 e :=
  conflict_iff check_43edd8188fe4_22 e
example : tests check_43edd8188fe4_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《临沂市美丽乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0241cf8826194
原文节选
第二十三条（节选）　禁止违反有关规定将城镇生活垃圾、建筑垃圾、工业废弃物、医疗废弃物等向指定场所以外的农村地区转移、倾倒、填埋。
直接禁止行为
-/
def check_43f16a4da418_23 : Rule := ⟨.direct, "", "", "违反有关规定将城镇生活垃圾、建筑垃圾、工业废弃物、医疗废弃物等向指定场所以外的农村地区转移、倾倒、填埋"⟩
theorem rule_43f16a4da418_23 (e : Evidence) :
    review check_43f16a4da418_23 e = .conflict ↔ conflictFacts check_43f16a4da418_23 e :=
  conflict_iff check_43f16a4da418_23 e
example : tests check_43f16a4da418_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《临沂市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241f332f6a93
原文节选
第二十三条（节选）　在城市、县城公共供水管网覆盖区域，不得新建地下水取水工程。
直接禁止行为
-/
def check_24b216551924_23 : Rule := ⟨.direct, "在城市、县城公共供水管网覆盖区域，", "", "新建地下水取水工程"⟩
theorem rule_24b216551924_23 (e : Evidence) :
    review check_24b216551924_23 e = .conflict ↔ conflictFacts check_24b216551924_23 e :=
  conflict_iff check_24b216551924_23 e
example : tests check_24b216551924_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
