import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《南充市《四川省嘉陵江流域生态环境保护条例》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5503e296d95
原文节选
第八条（节选）　市、县（市、区）人民政府应当充分尊重自然、顺应自然和保护自然，
办理程度核对
-/
def check_ca9bca9bef45_8 : Rule := ⟨"市、县（市、区）人民政府", .quality, "充分", "尊重自然、顺应自然和保护自然"⟩
theorem rule_ca9bca9bef45_8 (e : Evidence) :
    review check_ca9bca9bef45_8 e = .met ↔ fulfilled check_ca9bca9bef45_8 e :=
  met_iff check_ca9bca9bef45_8 e
example : tests check_ca9bca9bef45_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南充市《四川省嘉陵江流域生态环境保护条例》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5503e296d95
原文节选
第十二条（节选）　从事农作物、经济作物种植和植树造林、荒坡地开垦等农林生产活动，应当依法采取水土保持措施。
行动合法性核对
-/
def check_ca9bca9bef45_12 : Rule := ⟨"从事农作物、经济作物种植和植树造林、荒坡地开垦等农林生产活动，", .lawful, "依法", "采取水土保持措施"⟩
theorem rule_ca9bca9bef45_12 (e : Evidence) :
    review check_ca9bca9bef45_12 e = .met ↔ fulfilled check_ca9bca9bef45_12 e :=
  met_iff check_ca9bca9bef45_12 e
example : tests check_ca9bca9bef45_12 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第二十五条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构应当提前参与有关方面的地方性法规草案起草工作。
行动时效性核对
-/
def check_d463517bf8b4_25 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的地方性法规草案起草工作"⟩
theorem rule_d463517bf8b4_25 (e : Evidence) :
    review check_d463517bf8b4_25 e = .met ↔ fulfilled check_d463517bf8b4_25 e :=
  met_iff check_d463517bf8b4_25 e
example : tests check_d463517bf8b4_25 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南充市传统地方戏剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8f2607a020dc
原文节选
第十五条（节选）　在国土空间规划和城乡建设中，市、县（市、区）人民政府应当妥善保护利用传统地方戏剧的古戏台、古建筑、古遗迹。
办理程度核对
-/
def check_4b4f180cab7f_15 : Rule := ⟨"在国土空间规划和城乡建设中，市、县（市、区）人民政府", .quality, "妥善", "保护利用传统地方戏剧的古戏台、古建筑、古遗迹"⟩
theorem rule_4b4f180cab7f_15 (e : Evidence) :
    review check_4b4f180cab7f_15 e = .met ↔ fulfilled check_4b4f180cab7f_15 e :=
  met_iff check_4b4f180cab7f_15 e
example : tests check_4b4f180cab7f_15 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文节选
第十二条（节选）　市、市辖区人民政府及其有关部门应当积极开展城市景观风貌保护宣传和教育工作，
办理程度核对
-/
def check_cff42ec3936d_12 : Rule := ⟨"市、市辖区人民政府及其有关部门", .quality, "积极", "开展城市景观风貌保护宣传和教育工作"⟩
theorem rule_cff42ec3936d_12 (e : Evidence) :
    review check_cff42ec3936d_12 e = .met ↔ fulfilled check_cff42ec3936d_12 e :=
  met_iff check_cff42ec3936d_12 e
example : tests check_cff42ec3936d_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南充市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c8bf137c03
原文节选
第二十一条（节选）　市场监管、商务等主管部门应当按照各自职责维护市场秩序，
行动与明示依据核对
-/
def check_8d200477b451_21 : Rule := ⟨"市场监管、商务等主管部门", .reference, "按照各自职责", "维护市场秩序"⟩
theorem rule_8d200477b451_21 (e : Evidence) :
    review check_8d200477b451_21 e = .met ↔ fulfilled check_8d200477b451_21 e :=
  met_iff check_8d200477b451_21 e
example : tests check_8d200477b451_21 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南充市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c8bf137c03
原文节选
第二十七条（节选）　政务服务、医疗服务、金融服务、景区服务、公共服务等单位应当合理设置服务网点和窗口，
办理程度核对
-/
def check_8d200477b451_27 : Rule := ⟨"政务服务、医疗服务、金融服务、景区服务、公共服务等单位", .quality, "合理", "设置服务网点和窗口"⟩
theorem rule_8d200477b451_27 (e : Evidence) :
    review check_8d200477b451_27 e = .met ↔ fulfilled check_8d200477b451_27 e :=
  met_iff check_8d200477b451_27 e
example : tests check_8d200477b451_27 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南充市朱德纪念地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1539df6df3a89
原文节选
第二十条（节选）　南充市人民政府、仪陇县人民政府应当合理利用朱德纪念地红色资源，
办理程度核对
-/
def check_2e0867b974c7_20 : Rule := ⟨"南充市人民政府、仪陇县人民政府", .quality, "合理", "利用朱德纪念地红色资源"⟩
theorem rule_2e0867b974c7_20 (e : Evidence) :
    review check_2e0867b974c7_20 e = .met ↔ fulfilled check_2e0867b974c7_20 e :=
  met_iff check_2e0867b974c7_20 e
example : tests check_2e0867b974c7_20 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南充市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890ba2a3406123
原文节选
第七条（节选）　广播、电视、报刊等新闻媒体应当积极开展海绵城市公益宣传，
办理程度核对
-/
def check_5e3af66f11c0_7 : Rule := ⟨"广播、电视、报刊等新闻媒体", .quality, "积极", "开展海绵城市公益宣传"⟩
theorem rule_5e3af66f11c0_7 (e : Evidence) :
    review check_5e3af66f11c0_7 e = .met ↔ fulfilled check_5e3af66f11c0_7 e :=
  met_iff check_5e3af66f11c0_7 e
example : tests check_5e3af66f11c0_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南充市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890ba2a3406123
原文节选
第十三条（节选）　城市新建区域应当严格落实海绵城市建设要求，
办理程度核对
-/
def check_5e3af66f11c0_13 : Rule := ⟨"城市新建区域", .quality, "严格", "落实海绵城市建设要求"⟩
theorem rule_5e3af66f11c0_13 (e : Evidence) :
    review check_5e3af66f11c0_13 e = .met ↔ fulfilled check_5e3af66f11c0_13 e :=
  met_iff check_5e3af66f11c0_13 e
example : tests check_5e3af66f11c0_13 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南充市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194061ee1872f9a
原文节选
第十四条（节选）　商品的生产者、销售者应当严格执行国家有关限制产品过度包装的规定，
办理程度核对
-/
def check_5c8363c90964_14 : Rule := ⟨"商品的生产者、销售者", .quality, "严格", "执行国家有关限制产品过度包装的规定"⟩
theorem rule_5c8363c90964_14 (e : Evidence) :
    review check_5c8363c90964_14 e = .met ↔ fulfilled check_5c8363c90964_14 e :=
  met_iff check_5c8363c90964_14 e
example : tests check_5c8363c90964_14 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
