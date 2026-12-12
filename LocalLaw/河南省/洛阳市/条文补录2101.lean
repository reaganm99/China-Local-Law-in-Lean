import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《洛阳市人民代表大会及其常务委员会地方立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2889411d8
原文节选
第二十六条（节选）　根据需要，可以要求有关机关、组织派人说明情况。
许可条件与完整事项
-/
def check_16dfab14d359_26 : Rule := ⟨.may, some "根据需要", none, .none, "要求有关机关、组织派人说明情况"⟩
theorem rule_16dfab14d359_26 (e : Evidence) :
    review check_16dfab14d359_26 e = .allowed ↔ established check_16dfab14d359_26 e :=
  established_iff check_16dfab14d359_26 e
example : tests check_16dfab14d359_26 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文节选
第四十五条（节选）　县、区人民政府物业管理行政主管部门可以会同街道办事处、乡镇人民政府综合考虑规划条件、建筑物规模、共用设施设备、业主人数、自然界限、社区布局等因素，经征求相关业主意见后，为老旧住宅小区、零星院落划定物业管理区域。
许可条件与完整事项
-/
def check_f5f9713e0230_45 : Rule := ⟨.may, none, some "县、区人民政府物业管理行政主管部门", .none, "会同街道办事处、乡镇人民政府综合考虑规划条件、建筑物规模、共用设施设备、业主人数、自然界限、社区布局等因素，经征求相关业主意见后，为老旧住宅小区、零星院落划定物业管理区域"⟩
theorem rule_f5f9713e0230_45 (e : Evidence) :
    review check_f5f9713e0230_45 e = .allowed ↔ established check_f5f9713e0230_45 e :=
  established_iff check_f5f9713e0230_45 e
example : tests check_f5f9713e0230_45 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文节选
第五十二条（节选）　城乡规划主管部门执法人员对建设工程实施监督检查时，有权进入施工现场调查情况、采集资料、组织勘测，要求有关单位和人员提供有关证件、材料；
行使条件与完整事项
-/
def check_a3a759068a4b_52 : Rule := ⟨.right, some "城乡规划主管部门执法人员对建设工程实施监督检查时", none, .none, "进入施工现场调查情况、采集资料、组织勘测，要求有关单位和人员提供有关证件、材料"⟩
theorem rule_a3a759068a4b_52 (e : Evidence) :
    review check_a3a759068a4b_52 e = .entitled ↔ established check_a3a759068a4b_52 e :=
  established_iff check_a3a759068a4b_52 e
example : tests check_a3a759068a4b_52 =
    [.entitled, .outside, .outside, .outside, .entitled, .entitled, .pending, .pending, .outside] := by rfl

/- 《洛阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359
原文节选
第十五条（节选）　经市人民政府批准，可以按照规定采用作价出资等方式给城市轨道交通经营单位实施综合开发。
许可条件与完整事项
-/
def check_cbeff2c52096_15 : Rule := ⟨.may, some "经市人民政府批准", none, .none, "按照规定采用作价出资等方式给城市轨道交通经营单位实施综合开发"⟩
theorem rule_cbeff2c52096_15 (e : Evidence) :
    review check_cbeff2c52096_15 e = .allowed ↔ established check_cbeff2c52096_15 e :=
  established_iff check_cbeff2c52096_15 e
example : tests check_cbeff2c52096_15 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《洛阳市洛浦公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e41608e7331
原文节选
第二条（节选）　市人民政府可以根据城市总体规划的调整情况重新确定公园范围，报市人大常委会备案。
许可条件与完整事项
-/
def check_2c8faa8e105d_2 : Rule := ⟨.may, none, some "市人民政府", .none, "根据城市总体规划的调整情况重新确定公园范围，报市人大常委会备案"⟩
theorem rule_2c8faa8e105d_2 (e : Evidence) :
    review check_2c8faa8e105d_2 e = .allowed ↔ established check_2c8faa8e105d_2 e :=
  established_iff check_2c8faa8e105d_2 e
example : tests check_2c8faa8e105d_2 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《洛阳市龙门石窟保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d68aad1582
原文节选
第十八条（节选）　根据文物保护、考古发掘和保护建设工作的需要，可以依法将龙门石窟保护区域内集体所有的土地征收为国有土地；
许可条件与完整事项
-/
def check_6b80aebe99ad_18 : Rule := ⟨.may, some "根据文物保护、考古发掘和保护建设工作的需要", none, .none, "依法将龙门石窟保护区域内集体所有的土地征收为国有土地"⟩
theorem rule_6b80aebe99ad_18 (e : Evidence) :
    review check_6b80aebe99ad_18 e = .allowed ↔ established check_6b80aebe99ad_18 e :=
  established_iff check_6b80aebe99ad_18 e
example : tests check_6b80aebe99ad_18 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
