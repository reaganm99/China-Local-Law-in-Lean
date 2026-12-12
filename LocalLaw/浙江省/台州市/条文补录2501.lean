import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《台州市企业信用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c565239e0827
原文节选
第十二条（节选）　市、县（市、区）发展和改革部门应当合理设置企业信用信息查询窗口，
办理程度核对
-/
def check_e1917e0f8ae2_12 : Rule := ⟨"市、县（市、区）发展和改革部门", .quality, "合理", "设置企业信用信息查询窗口"⟩
theorem rule_e1917e0f8ae2_12 (e : Evidence) :
    review check_e1917e0f8ae2_12 e = .met ↔ fulfilled check_e1917e0f8ae2_12 e :=
  met_iff check_e1917e0f8ae2_12 e
example : tests check_e1917e0f8ae2_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《台州市共富工坊建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8baec20468c
原文节选
第十九条（节选）　共富工坊经营主体应当依法进行生产经营，
行动合法性核对
-/
def check_b7a5371a28f7_19 : Rule := ⟨"共富工坊经营主体", .lawful, "依法", "进行生产经营"⟩
theorem rule_b7a5371a28f7_19 (e : Evidence) :
    review check_b7a5371a28f7_19 e = .met ↔ fulfilled check_b7a5371a28f7_19 e :=
  met_iff check_b7a5371a28f7_19 e
example : tests check_b7a5371a28f7_19 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《台州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810849a50e6
原文节选
第八条（节选）　有关的专门委员会、常务委员会工作机构应当提前参与有关方面的地方性法规草案起草工作。
行动时效性核对
-/
def check_53d701852949_8 : Rule := ⟨"有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的地方性法规草案起草工作"⟩
theorem rule_53d701852949_8 (e : Evidence) :
    review check_53d701852949_8 e = .met ↔ fulfilled check_53d701852949_8 e :=
  met_iff check_53d701852949_8 e
example : tests check_53d701852949_8 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《台州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810880750ea
原文节选
第十四条（节选）　市容和环境卫生责任人应当按照责任要求履行市容环境卫生责任。
行动与明示依据核对
-/
def check_4a0e015fb313_14 : Rule := ⟨"市容和环境卫生责任人", .reference, "按照责任要求", "履行市容环境卫生责任"⟩
theorem rule_4a0e015fb313_14 (e : Evidence) :
    review check_4a0e015fb313_14 e = .met ↔ fulfilled check_4a0e015fb313_14 e :=
  met_iff check_4a0e015fb313_14 e
example : tests check_4a0e015fb313_14 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《台州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a7fc4bd4679
原文节选
第二十一条（节选）　城市更新实施主体应当依法开展城市更新实施活动，
行动合法性核对
-/
def check_4464008d9449_21 : Rule := ⟨"城市更新实施主体", .lawful, "依法", "开展城市更新实施活动"⟩
theorem rule_4464008d9449_21 (e : Evidence) :
    review check_4464008d9449_21 e = .met ↔ fulfilled check_4464008d9449_21 e :=
  met_iff check_4464008d9449_21 e
example : tests check_4464008d9449_21 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《台州市小微企业普惠金融服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900d1668a3a46
原文节选
第三十九条（节选）　金融机构、地方金融组织应当依法规范经营，
行动合法性核对
-/
def check_bc11b548a2a2_39 : Rule := ⟨"金融机构、地方金融组织", .lawful, "依法", "规范经营"⟩
theorem rule_bc11b548a2a2_39 (e : Evidence) :
    review check_bc11b548a2a2_39 e = .met ↔ fulfilled check_bc11b548a2a2_39 e :=
  met_iff check_bc11b548a2a2_39 e
example : tests check_bc11b548a2a2_39 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《台州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751add57073005
原文节选
第二十一条（节选）　精神文明建设工作机构、有关单位应当积极开展文明行为宣传教育活动，
办理程度核对
-/
def check_25db63ff0069_21 : Rule := ⟨"精神文明建设工作机构、有关单位", .quality, "积极", "开展文明行为宣传教育活动"⟩
theorem rule_25db63ff0069_21 (e : Evidence) :
    review check_25db63ff0069_21 e = .met ↔ fulfilled check_25db63ff0069_21 e :=
  met_iff check_25db63ff0069_21 e
example : tests check_25db63ff0069_21 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《台州市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea69c405751
原文节选
第六条（节选）　市、相关县（市、区）人民政府应当积极参与与浙东唐诗之路文化相关的国际、省际文化交流活动和项目合作，
办理程度核对
-/
def check_ac19a48ff19b_6 : Rule := ⟨"市、相关县（市、区）人民政府", .quality, "积极", "参与与浙东唐诗之路文化相关的国际、省际文化交流活动和项目合作"⟩
theorem rule_ac19a48ff19b_6 (e : Evidence) :
    review check_ac19a48ff19b_6 e = .met ↔ fulfilled check_ac19a48ff19b_6 e :=
  met_iff check_ac19a48ff19b_6 e
example : tests check_ac19a48ff19b_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
