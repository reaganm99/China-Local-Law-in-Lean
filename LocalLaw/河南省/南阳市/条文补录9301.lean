import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《南阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183836ac8f859d9
原文节选
第二十四条（节选）　市、县(市）、区人民政府设立的线下政务服务机构应当按照下列要求提供政务服务：（一）健全并公开预约办理、预审咨询、一次性告知、限时办结等制度；（二）设置自助办事设备，指定专门工作人员提供咨询、指导服务；（三）未提供预约服务的，不得限定每日办件数量；（四）行政审批事项由两个以上部门审批的，实行联合办理，进行联审联批；（五）其他应该提供的合理服务。
按项核对办理要求
-/
def check_17ce3eecf48b_24 : Rule :=
  ⟨"市、县(市）、区人民政府设立的线下政务服务机构应当按照下列要求提供政务服务：", .duty, ["健全并公开预约办理、预审咨询、一次性告知、限时办结等制度", "设置自助办事设备，指定专门工作人员提供咨询、指导服务", "未提供预约服务的，不得限定每日办件数量", "行政审批事项由两个以上部门审批的，实行联合办理，进行联审联批", "其他应该提供的合理服务"]⟩
theorem rule_17ce3eecf48b_24 (i : Nat) (e : Evidence) :
    review check_17ce3eecf48b_24 i e = positive check_17ce3eecf48b_24.mode ↔
    e.scope check_17ce3eecf48b_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_17ce3eecf48b_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_17ce3eecf48b_24 i e
example : tests check_17ce3eecf48b_24 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《南阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808fb2f311a0
原文节选
第二十一条（节选）　城市绿地的养护管理责任按照下列规定确定：（一）政府投资建设绿地的养护管理，由城市绿化行政主管部门或者园林绿化管理机构委托的城市绿化养护管理单位负责，或者由市、县（市、区）人民政府确定的单位负责；（二）居住区绿地的养护管理，实行物业管理的，由物业管理单位负责，未实行物业管理的，由建设单位负责，建设单位不明的，由其所在地的乡（镇）人民政府、街道办事处负责组织管理；（三）建设工程范围内保留的绿地，在建设期间由建设单位负责养护管理；（四）其他绿地的养护管理，由其所有人负责。
按项核对办理规定
-/
def check_2aa627e0ad32_21 : Rule :=
  ⟨"城市绿地的养护管理责任按照下列规定确定：", .standard, ["政府投资建设绿地的养护管理，由城市绿化行政主管部门或者园林绿化管理机构委托的城市绿化养护管理单位负责，或者由市、县（市、区）人民政府确定的单位负责", "居住区绿地的养护管理，实行物业管理的，由物业管理单位负责，未实行物业管理的，由建设单位负责，建设单位不明的，由其所在地的乡（镇）人民政府、街道办事处负责组织管理", "建设工程范围内保留的绿地，在建设期间由建设单位负责养护管理", "其他绿地的养护管理，由其所有人负责"]⟩
theorem rule_2aa627e0ad32_21 (i : Nat) (e : Evidence) :
    review check_2aa627e0ad32_21 i e = positive check_2aa627e0ad32_21.mode ↔
    e.scope check_2aa627e0ad32_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2aa627e0ad32_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2aa627e0ad32_21 i e
example : tests check_2aa627e0ad32_21 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《南阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a763f82017a7938398d016a
原文节选
第十七条（节选）　学校应当加强文明校园建设,保障学生健康成长，遵守下列规定:（一）坚持立德树人，加强思想道德教育，培育优良校风、教风、学风；（二）弘扬中华优秀传统文化，加强学生文明行为养成教育、礼仪礼节教育和心理健康教育；（三）引导学生、家长以及其他人员尊师重教，自觉维护教学秩序；（四）加强师德师风建设，规范教育教学行为,禁止侮辱、谩骂、体罚学生；（五）完善校园文化设施，开展形式多样的校园文化活动,培育健康向上的校园文化；（六）净化、绿化、美化校园环境,建设美丽校园；（七）加强法治宣传教育，防止校园欺凌，建设平安校园；（八）将节约教育纳入课堂教学，培养学生节俭意识，反对餐饮浪费；（九）法律、法规的其他规定。
按项核对办理要求
-/
def check_8f3d0a0a6e65_17 : Rule :=
  ⟨"学校应当加强文明校园建设,保障学生健康成长，遵守下列规定:", .duty, ["坚持立德树人，加强思想道德教育，培育优良校风、教风、学风", "弘扬中华优秀传统文化，加强学生文明行为养成教育、礼仪礼节教育和心理健康教育", "引导学生、家长以及其他人员尊师重教，自觉维护教学秩序", "加强师德师风建设，规范教育教学行为,禁止侮辱、谩骂、体罚学生", "完善校园文化设施，开展形式多样的校园文化活动,培育健康向上的校园文化", "净化、绿化、美化校园环境,建设美丽校园", "加强法治宣传教育，防止校园欺凌，建设平安校园", "将节约教育纳入课堂教学，培养学生节俭意识，反对餐饮浪费", "法律、法规的其他规定"]⟩
theorem rule_8f3d0a0a6e65_17 (i : Nat) (e : Evidence) :
    review check_8f3d0a0a6e65_17 i e = positive check_8f3d0a0a6e65_17.mode ↔
    e.scope check_8f3d0a0a6e65_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8f3d0a0a6e65_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8f3d0a0a6e65_17 i e
example : tests check_8f3d0a0a6e65_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《南阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a763f82017a7938398d016a
原文节选
第二十条（节选）　行政执法人员应当文明、规范执法，遵守下列规定：（一）按照规定着装和佩戴执法标识；（二）出示执法证件，向当事人和相关人员表明身份；（三）行为规范，文明用语；（四）驾（乘）执法车辆遵守交通规则；（五）法律、法规的其他规定。
按项核对办理要求
-/
def check_8f3d0a0a6e65_20 : Rule :=
  ⟨"行政执法人员应当文明、规范执法，遵守下列规定：", .duty, ["按照规定着装和佩戴执法标识", "出示执法证件，向当事人和相关人员表明身份", "行为规范，文明用语", "驾（乘）执法车辆遵守交通规则", "法律、法规的其他规定"]⟩
theorem rule_8f3d0a0a6e65_20 (i : Nat) (e : Evidence) :
    review check_8f3d0a0a6e65_20 i e = positive check_8f3d0a0a6e65_20.mode ↔
    e.scope check_8f3d0a0a6e65_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8f3d0a0a6e65_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8f3d0a0a6e65_20 i e
example : tests check_8f3d0a0a6e65_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《南阳市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd82fdc6449a2
原文节选
第十一条（节选）　有关部门履行下列职责时，涉及不可移动文物的，应当征询同级文物行政主管部门的意见:（一）组织编制国土空间规划;（二）确定旧城区、棚户区改造范围;（三）征收、拆迁房屋和其他设施;（四）进行土地储备、出让；（五）法律、法规规定的其他情况。
按项核对明列职责
-/
def check_c1b4f83ac9bc_11 : Rule :=
  ⟨"有关部门履行下列职责时，涉及不可移动文物的，应当征询同级文物行政主管部门的意见:", .role, ["组织编制国土空间规划", "确定旧城区、棚户区改造范围", "征收、拆迁房屋和其他设施", "进行土地储备、出让", "法律、法规规定的其他情况"]⟩
theorem rule_c1b4f83ac9bc_11 (i : Nat) (e : Evidence) :
    review check_c1b4f83ac9bc_11 i e = positive check_c1b4f83ac9bc_11.mode ↔
    e.scope check_c1b4f83ac9bc_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c1b4f83ac9bc_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c1b4f83ac9bc_11 i e
example : tests check_c1b4f83ac9bc_11 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .notMatched, .notMatched, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《南阳市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
原文节选
第十七条（节选）　市、县（市、区）人民政府应当对下列区域实行重点保护：（一）丹江流域南水北调水源地、淮河源头水源地、白河饮用水水源地等水源保护区；（二）宝天曼国家级自然保护区、伏牛山国家级自然保护区、高乐山国家级自然保护区、河南南阳恐龙蛋化石群国家级自然保护区、丹江湿地国家级自然保护区等自然保护区；（三）寺山国家森林公园、淮河源国家森林公园、独山森林公园、紫山森林公园等森林公园；（四）南阳白河国家湿地公园、邓州湍河国家湿地公园、淅川丹阳湖国家湿地公园、唐河友兰国家湿地公园等湿地公园；（五）南阳伏牛山世界地质公园、南阳宝天曼世界地质公园等地质公园；（六）其他需要重点保护的区域。
按项核对办理要求
-/
def check_1626f539fee1_17 : Rule :=
  ⟨"市、县（市、区）人民政府应当对下列区域实行重点保护：", .duty, ["丹江流域南水北调水源地、淮河源头水源地、白河饮用水水源地等水源保护区", "宝天曼国家级自然保护区、伏牛山国家级自然保护区、高乐山国家级自然保护区、河南南阳恐龙蛋化石群国家级自然保护区、丹江湿地国家级自然保护区等自然保护区", "寺山国家森林公园、淮河源国家森林公园、独山森林公园、紫山森林公园等森林公园", "南阳白河国家湿地公园、邓州湍河国家湿地公园、淅川丹阳湖国家湿地公园、唐河友兰国家湿地公园等湿地公园", "南阳伏牛山世界地质公园、南阳宝天曼世界地质公园等地质公园", "其他需要重点保护的区域"]⟩
theorem rule_1626f539fee1_17 (i : Nat) (e : Evidence) :
    review check_1626f539fee1_17 i e = positive check_1626f539fee1_17.mode ↔
    e.scope check_1626f539fee1_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1626f539fee1_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1626f539fee1_17 i e
example : tests check_1626f539fee1_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
