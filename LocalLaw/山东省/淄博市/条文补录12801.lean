import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《淄博市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1603612daf
原文节选
第十五条（节选）　建设基础资料档案包括：（一）城乡建设历史资料，包括城乡历史沿革、历史文化遗迹和地名、建筑、设施发展史等材料;（二）部门和单位形成的具有保存价值的城乡建设业务管理和业务技术材料;（三）有关城乡建设的规范性文件、计划、统计和设计、施工等材料;（四）城乡建设重要科研成果和获奖项目材料。
列举事项的分项归属
-/
def check_acc2d22a4989_15 : Rule :=
  ⟨"建设基础资料档案包括：", .candidate, ["城乡建设历史资料，包括城乡历史沿革、历史文化遗迹和地名、建筑、设施发展史等材料", "部门和单位形成的具有保存价值的城乡建设业务管理和业务技术材料", "有关城乡建设的规范性文件、计划、统计和设计、施工等材料", "城乡建设重要科研成果和获奖项目材料"]⟩
theorem rule_acc2d22a4989_15 (e : Evidence) :
    confirmed check_acc2d22a4989_15 e = true ↔ e.sameCase = true ∧ e.common check_acc2d22a4989_15.head = .yes ∧
      (∃ s ∈ check_acc2d22a4989_15.items, matched check_acc2d22a4989_15 e s = true) ∧
      (requiresAll check_acc2d22a4989_15.mode = true → ∀ s ∈ check_acc2d22a4989_15.items, accounted check_acc2d22a4989_15 e s = true) :=
  confirmed_iff check_acc2d22a4989_15 e
set_option maxRecDepth 4096 in
example : tests check_acc2d22a4989_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《淄博市太河水库饮用水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0236da73a59c2
原文节选
第十一条（节选）　供水工程设施保护管理范围：（一）饮用水引水渠渠顶两侧外沿向外三点二米以内的区域为管理范围，渠顶两侧外沿向外十米以内的区域为保护范围；（二）渡槽中心线向两侧各外延七点五米（桐古渡槽中心线向两侧各外延十五米）之间的区域为管理范围，土地确权边界线向外二百五十米以内的区域为保护范围；（三）箱涵两侧外沿向外四米以内的区域为管理范围，箱涵两侧外沿向外十米以内的区域为保护范围；（四）地下输水管道，自管道中心线向两侧水平方向各外延三十米之间的区域为保护范围；（五）水闸的土地确权范围为管理范围，土地确权边界线向外二百五十米以内的区域为保护范围；（六）输水隧洞，自隧洞中心线向两侧水平方向各外延一百米之间的区域为保护范围；（七）管理场所的土地确权范围为管理范围，土地确权边界线向外十米以内的区域为保护范围。
列举事项的分项归属
-/
def check_9e3a5f471a41_11 : Rule :=
  ⟨"供水工程设施保护管理范围：", .candidate, ["饮用水引水渠渠顶两侧外沿向外三点二米以内的区域为管理范围，渠顶两侧外沿向外十米以内的区域为保护范围", "渡槽中心线向两侧各外延七点五米（桐古渡槽中心线向两侧各外延十五米）之间的区域为管理范围，土地确权边界线向外二百五十米以内的区域为保护范围", "箱涵两侧外沿向外四米以内的区域为管理范围，箱涵两侧外沿向外十米以内的区域为保护范围", "地下输水管道，自管道中心线向两侧水平方向各外延三十米之间的区域为保护范围", "水闸的土地确权范围为管理范围，土地确权边界线向外二百五十米以内的区域为保护范围", "输水隧洞，自隧洞中心线向两侧水平方向各外延一百米之间的区域为保护范围", "管理场所的土地确权范围为管理范围，土地确权边界线向外十米以内的区域为保护范围"]⟩
theorem rule_9e3a5f471a41_11 (e : Evidence) :
    confirmed check_9e3a5f471a41_11 e = true ↔ e.sameCase = true ∧ e.common check_9e3a5f471a41_11.head = .yes ∧
      (∃ s ∈ check_9e3a5f471a41_11.items, matched check_9e3a5f471a41_11 e s = true) ∧
      (requiresAll check_9e3a5f471a41_11.mode = true → ∀ s ∈ check_9e3a5f471a41_11.items, accounted check_9e3a5f471a41_11 e s = true) :=
  confirmed_iff check_9e3a5f471a41_11 e
set_option maxRecDepth 4096 in
example : tests check_9e3a5f471a41_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《淄博市户外广告设置和建筑物外立面保持整洁管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758be0e1495454
原文节选
第十六条（节选）　设置大型户外广告设施应当遵守下列规定:（一）按照批准的位置、形式、规格、数量、材质等要求进行设计，不得擅自变更；需要变更的，按照设计审批程序办理变更手续；（二）按照户外广告设置技术规范和国家、省有关安全技术规范设置，不得影响公共安全；（三）选用节约能源、符合环境保护要求的材料，避免噪声污染、光污染和遮挡日照；（四）取得设置许可三个月内设置完毕；逾期未设置的，设置许可自行失效。
逐项要求的履行记录
-/
def check_1c37f3c31ecf_16 : Rule :=
  ⟨"设置大型户外广告设施应当遵守下列规定:", .duty, ["按照批准的位置、形式、规格、数量、材质等要求进行设计，不得擅自变更；需要变更的，按照设计审批程序办理变更手续", "按照户外广告设置技术规范和国家、省有关安全技术规范设置，不得影响公共安全", "选用节约能源、符合环境保护要求的材料，避免噪声污染、光污染和遮挡日照", "取得设置许可三个月内设置完毕；逾期未设置的，设置许可自行失效"]⟩
theorem rule_1c37f3c31ecf_16 (e : Evidence) :
    confirmed check_1c37f3c31ecf_16 e = true ↔ e.sameCase = true ∧ e.common check_1c37f3c31ecf_16.head = .yes ∧
      (∃ s ∈ check_1c37f3c31ecf_16.items, matched check_1c37f3c31ecf_16 e s = true) ∧
      (requiresAll check_1c37f3c31ecf_16.mode = true → ∀ s ∈ check_1c37f3c31ecf_16.items, accounted check_1c37f3c31ecf_16 e s = true) :=
  confirmed_iff check_1c37f3c31ecf_16 e
set_option maxRecDepth 4096 in
example : tests check_1c37f3c31ecf_16 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《淄博市田庄水库保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0236e7fce59c7
原文节选
第七条（节选）　水库管理、保护范围：（一）水库大坝上、下游坡脚外二百米区域内为管理范围，二百米至三百米区域、水库大坝北端北延三百五十米区域内为保护范围；（二）副坝坡脚外五十米区域内为管理范围，五十米至一百五十米区域为保护范围；（三）水库溢洪道边线外五十米区域内为管理范围，边线外五十米至一百米区域为保护范围；（四）水库大坝迎水坝坡、坝顶路面、防汛公路路面为管理范围；（五）水库其他管理设施的土地确权范围为管理范围，土地确权范围外五米以内为保护范围；（六）水库防洪水位线以内的水域和陆域为管理范围，防洪水位线至水库校核水位线之间的水域和陆域为保护范围。
列举事项的分项归属
-/
def check_4acb9d271eeb_7 : Rule :=
  ⟨"水库管理、保护范围：", .candidate, ["水库大坝上、下游坡脚外二百米区域内为管理范围，二百米至三百米区域、水库大坝北端北延三百五十米区域内为保护范围", "副坝坡脚外五十米区域内为管理范围，五十米至一百五十米区域为保护范围", "水库溢洪道边线外五十米区域内为管理范围，边线外五十米至一百米区域为保护范围", "水库大坝迎水坝坡、坝顶路面、防汛公路路面为管理范围", "水库其他管理设施的土地确权范围为管理范围，土地确权范围外五米以内为保护范围", "水库防洪水位线以内的水域和陆域为管理范围，防洪水位线至水库校核水位线之间的水域和陆域为保护范围"]⟩
theorem rule_4acb9d271eeb_7 (e : Evidence) :
    confirmed check_4acb9d271eeb_7 e = true ↔ e.sameCase = true ∧ e.common check_4acb9d271eeb_7.head = .yes ∧
      (∃ s ∈ check_4acb9d271eeb_7.items, matched check_4acb9d271eeb_7 e s = true) ∧
      (requiresAll check_4acb9d271eeb_7.mode = true → ∀ s ∈ check_4acb9d271eeb_7.items, accounted check_4acb9d271eeb_7 e s = true) :=
  confirmed_iff check_4acb9d271eeb_7 e
set_option maxRecDepth 4096 in
example : tests check_4acb9d271eeb_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《淄博市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd
原文节选
第三十六条（节选）　电梯有下列情形之一需要继续使用的，使用管理单位可以委托具有评估资质的机构进行安全评估：（一）主要零部件达到设计使用次数的;（二）故障发生频率高，并且所有权人同意评估的;（三）使用十五年以上的;（四）其他情形需要进行安全评估的。
择一事由的触发
-/
def check_67190466cbb5_36 : Rule :=
  ⟨"电梯有下列情形之一需要继续使用的，使用管理单位可以委托具有评估资质的机构进行安全评估：", .reason, ["主要零部件达到设计使用次数的", "故障发生频率高，并且所有权人同意评估的", "使用十五年以上的", "其他情形需要进行安全评估的"]⟩
theorem rule_67190466cbb5_36 (e : Evidence) :
    confirmed check_67190466cbb5_36 e = true ↔ e.sameCase = true ∧ e.common check_67190466cbb5_36.head = .yes ∧
      (∃ s ∈ check_67190466cbb5_36.items, matched check_67190466cbb5_36 e s = true) ∧
      (requiresAll check_67190466cbb5_36.mode = true → ∀ s ∈ check_67190466cbb5_36.items, accounted check_67190466cbb5_36 e s = true) :=
  confirmed_iff check_67190466cbb5_36 e
set_option maxRecDepth 4096 in
example : tests check_67190466cbb5_36 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《淄博市萌山水库保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0236c838b763d
原文节选
第八条（节选）　水库管理、保护范围为：（一）水库大坝背坡及坡脚（指背坡坝脚和坝端坡脚）外延二百米区域为管理范围，坡脚外二百米至五百米区域为保护范围；（二）水库溢洪道边线外五十米以内为管理范围，边线外五十米至一百米区域为保护范围；（三）水库大坝迎水坝坡、坝顶路面及水库自建的防汛公路路面为管理范围；（四）水库干渠两侧坡脚外四米以内为管理范围，坡脚外四米至十五米区域为保护范围；（五）输水管道外缘两侧二米以内为管理范围，外缘两侧二米至五米区域为保护范围；（六）水库其他管理设施的土地确权范围为管理范围，土地确权范围外五米以内为保护范围；（七）水库防洪水位线以内的水域和陆域为管理范围，水库防洪水位线至范阳河、白泥河及其他河流分水岭范围内的区域为保护范围。
列举事项的分项归属
-/
def check_8036a5a74981_8 : Rule :=
  ⟨"水库管理、保护范围为：", .candidate, ["水库大坝背坡及坡脚（指背坡坝脚和坝端坡脚）外延二百米区域为管理范围，坡脚外二百米至五百米区域为保护范围", "水库溢洪道边线外五十米以内为管理范围，边线外五十米至一百米区域为保护范围", "水库大坝迎水坝坡、坝顶路面及水库自建的防汛公路路面为管理范围", "水库干渠两侧坡脚外四米以内为管理范围，坡脚外四米至十五米区域为保护范围", "输水管道外缘两侧二米以内为管理范围，外缘两侧二米至五米区域为保护范围", "水库其他管理设施的土地确权范围为管理范围，土地确权范围外五米以内为保护范围", "水库防洪水位线以内的水域和陆域为管理范围，水库防洪水位线至范阳河、白泥河及其他河流分水岭范围内的区域为保护范围"]⟩
theorem rule_8036a5a74981_8 (e : Evidence) :
    confirmed check_8036a5a74981_8 e = true ↔ e.sameCase = true ∧ e.common check_8036a5a74981_8.head = .yes ∧
      (∃ s ∈ check_8036a5a74981_8.items, matched check_8036a5a74981_8 e s = true) ∧
      (requiresAll check_8036a5a74981_8.mode = true → ∀ s ∈ check_8036a5a74981_8.items, accounted check_8036a5a74981_8 e s = true) :=
  confirmed_iff check_8036a5a74981_8 e
set_option maxRecDepth 4096 in
example : tests check_8036a5a74981_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
